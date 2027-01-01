"""GNU R interface, see http://www.r-project.org

TODO: free memory when CTRL+C pressed, even on Windows
"""

import re

from shlex import quote
from typing import Iterable, IO, Optional, Tuple

from stimulus.errors import NoSuchTypeError
from stimulus.model import ParamMode, ParamSpec
from stimulus.model.functions import FunctionDescriptor

from .base import (
    BlockBasedCodeGenerator,
    SingleBlockCodeGenerator,
)
from .utils import create_indentation_function


indent = create_indentation_function("  ")

# An optional argument converted under `if (!Rf_isNull(...))` gets an
# `else` branch from here that leaves the C variable in the same state as the
# conversion would: initialized and on the finally stack. This is needed when
# the C variable is passed to igraph and destroyed regardless of `NULL`, as for
# the output side of an INOUT argument. Keyed by C type, then by mode, because
# the IN conversion of some types (MATRIX) is a non-owning view that is never
# destroyed.
init_functions = {
    "igraph_vector_int_t": {
        "IN": "IGRAPH_R_CHECK(igraph_vector_int_init(&%C%, 0));\nIGRAPH_FINALLY(igraph_vector_int_destroy, &%C%);",
        "INOUT": "IGRAPH_R_CHECK(igraph_vector_int_init(&%C%, 0));\nIGRAPH_FINALLY(igraph_vector_int_destroy, &%C%);",
    },
    "igraph_matrix_t": {
        "INOUT": "IGRAPH_R_CHECK(igraph_matrix_init(&%C%, 0, 0));\nIGRAPH_FINALLY(igraph_matrix_destroy, &%C%);",
    },
}


def get_r_parameter_name(param: ParamSpec) -> str:
    result = param.name_in_higher_level_interface
    # Keep snake_case for _impl functions
    return result


def optional_wrapper_c(conv: str, c_type: str, mode: str) -> str:
    # Workaround for legacy types in R which have Rf_isNull
    # TODO: refactoring types in R
    if "Rf_isNull" in conv:
        return conv
    result = ""
    optional_template = ["if (!Rf_isNull(%I%)) {\n", indent(conv), "\n}"]

    init = init_functions.get(c_type, {}).get(mode)
    if init:
        optional_template += [" else {\n", indent(init), "\n}"]

    return result.join(optional_template)


def optional_wrapper_r(conv: str) -> str:
    if "is.null" in conv:
        return conv

    return f"if (!is.null(%I%)) {{\n{indent(conv)}\n}}"


def format_switch_statement(code: str) -> str:
    """Format switch statements with proper spacing and line breaks."""
    # Match switch(...) or switch_igraph_arg(...) patterns
    switch_pattern = r'(switch(?:_igraph_arg)?\([^,]+)(,\s*)([^)]+)(\))'

    def format_switch_args(match):
        prefix = match.group(1)  # "switch(igraph_match_arg(mode)"
        comma = match.group(2)   # ","
        args = match.group(3)    # the key-value pairs
        suffix = match.group(4)  # ")"

        # Split by comma, preserving quoted strings
        parts = []
        current = []
        in_quotes = False
        paren_depth = 0

        for char in args:
            if char == '"' and (not current or current[-1] != '\\'):
                in_quotes = not in_quotes
            elif char == '(' and not in_quotes:
                paren_depth += 1
            elif char == ')' and not in_quotes:
                paren_depth -= 1
            elif char == ',' and not in_quotes and paren_depth == 0:
                parts.append(''.join(current).strip())
                current = []
                continue
            current.append(char)

        if current:
            parts.append(''.join(current).strip())

        # Check if we should format multiline (more than 3 parts or total length > 80)
        total_len = len(prefix) + len(comma) + sum(len(p) for p in parts) + len(parts) * 2 + len(suffix)

        if len(parts) > 3 or total_len > 80:
            # Format multiline with proper spacing around =
            formatted_parts = []
            for part in parts:
                # Add spaces around = in key-value pairs
                part = re.sub(r'(["\w]+)=(\S)', r'\1 = \2', part)
                formatted_parts.append(part)

            # Create multiline format: put the first argument on its own
            # line after the opening 'switch(' or 'switch_igraph_arg(' and indent the remaining
            # key/value parts further.
            indent_str = '    '
            # prefix currently holds 'switch(some_expr' or 'switch_igraph_arg(some_expr' — we want
            # to emit 'switch(\n    some_expr,\n' or 'switch_igraph_arg(\n    some_expr,\n' (use indent_str)
            paren_pos = prefix.find('(')
            func_name = prefix[:paren_pos]
            first_arg = prefix[paren_pos + 1:].strip()
            result = func_name + '(\n' + indent_str + first_arg + ',\n'
            for i, part in enumerate(formatted_parts):
                result += indent_str + part
                if i < len(formatted_parts) - 1:
                    result += ','
                result += '\n'
            result += '  ' + suffix
            return result
        else:
            # Single line format with spaces around =
            formatted_parts = []
            for part in parts:
                part = re.sub(r'(["\w]+)=(\S)', r'\1 = \2', part)
                formatted_parts.append(part)
            return prefix + ', ' + ', '.join(formatted_parts) + suffix

    return re.sub(switch_pattern, format_switch_args, code)


class RRCodeGenerator(SingleBlockCodeGenerator):
    def generate_function(self, function: str, out: IO[str]) -> None:
        # Check types
        self.check_types_of_function(function)

        # Get function specification
        spec = self.get_function_descriptor(function)

        # Derive name of R function
        name = spec.get_name_in_generated_code("R")

        ## Header
        ## do_par handles the translation of a single argument in the
        ## header. Pretty simple, the only difficulty is that we
        ## might need to add default values. Default values are taken
        ## from a language specific dictionary, this is compiled from
        ## the type file(s).

        ## So we take all arguments with mode 'IN' or 'INOUT' and
        ## check whether they have a default value. If yes then we
        ## check if the default value is given in the type file. If
        ## yes then we use the value given there, otherwise the
        ## default value is used as is.

        ## Finally, if the function designates one or more of its output
        ## parameters as primary parameters, and there is at least one
        ## non-primary output parameter, the function needs a "details"
        ## parameter as well that lets the user specify whether the
        ## non-primary parameters are needed.

        ## TODO(ntamas): if the function designates one or more of its
        ## arguments as "primary" and the user is not interested in the
        ## details, do not generate conversion code for the non-primary
        ## arguments if they are optional

        needs_details_arg = (
            spec.has_primary_output_parameter and spec.has_non_primary_output_parameter
        )

        out.write(name)
        out.write("_impl <- function(\n")

        def handle_input_argument(param: ParamSpec) -> str:
            tname = param.type
            type_desc = self.get_type_descriptor(tname)
            header = name_in_r_interface = get_r_parameter_name(param)
            if "HEADER" in type_desc:
                header = type_desc["HEADER"] or ""
            if header:
                header = header.replace("%I%", name_in_r_interface)
            else:
                header = ""

            default = param.get_default_value(type_desc) or (
                "NULL" if param.is_optional and header else ""
            )
            if default:
                header = f"{header} = {default}"

            for i, dep in enumerate(param.dependencies):
                header = header.replace("%I" + str(i + 1) + "%", dep)

            if re.search("%I[0-9]*%", header):
                self.log.error(
                    f"Missing HEADER dependency for {tname} {param.name} in function {function}"
                )

            return header

        head = [
            handle_input_argument(param)
            for param in spec.iter_input_parameters(reorder=True)
            if not param.is_keyword_only
        ]
        head = [h for h in head if h != ""]

        head2 = [
            handle_input_argument(param)
            for param in spec.iter_input_parameters(reorder=True)
            if param.is_keyword_only
        ]
        head2 = [h for h in head2 if h != ""]

        if head2:
            head.append("...")
            head.extend(head2)
            has_dots_arg = True
        else:
            has_dots_arg = False

        if needs_details_arg:
            if "details" in head:
                # We already have another parameter named "details" so we
                # pretend that we don't have primary output parameters
                self.log.warn(
                    f"Primary parameters declared for function {function}, which already "
                    f"has an argument named 'details'; not adding another one."
                )
                needs_details_arg = False
        if needs_details_arg:
            head.append("details = FALSE")

        # Format parameters: one per line with proper indentation
        if head:
            formatted_params = ",\n  ".join(head)
            out.write("  " + formatted_params + "\n")
        out.write(") {\n")

        ## Argument checks, INCONV
        ##
        ## We take 'IN' and 'INOUT' mode arguments and if they have an
        ## INCONV field then we use that. This is typically for
        ## argument checks, like we check here that the argument
        ## supplied for a graph is indeed an igraph graph object. We
        ## also convert numeric vectors to 'double' here.

        ## The INCONV fields are simply concatenated by newline
        ## characters.
        out.write("  # Argument checks\n")

        if has_dots_arg:
            out.write("  check_dots_empty()\n")

        def handle_argument_check(param: ParamSpec) -> str:
            tname = param.type
            t = self.get_type_descriptor(tname)
            res = t.get_input_conversion_template_for(param.mode)

            if param.is_optional and param.is_input and res:
                res = optional_wrapper_r(res)

            # Replace template placeholders
            res = indent(res).replace("%I%", get_r_parameter_name(param))
            for i, dep in enumerate(param.dependencies):
                res = res.replace("%I" + str(i + 1) + "%", dep)

            if re.search("%I[0-9]*%", res):
                self.log.error(
                    f"Missing IN dependency for {tname} {param.name} in function {function}"
                )

            # Format switch statements
            res = format_switch_statement(res)

            return res

        inconv = [handle_argument_check(param) for param in spec.iter_parameters()]
        inconv = [i for i in inconv if i != ""]
        out.write("\n".join(inconv) + "\n\n")

        ## Function call
        ## This is a bit more difficult than INCONV. Here we supply
        ## each argument to the .Call function, if the argument has a
        ## 'CALL' field then it is used, otherwise we simply use its
        ## name.
        ##
        ## Note that arguments with empty CALL fields are
        ## completely ignored, so giving an empty CALL field is
        ## different than not giving it at all.

        out.write("  on.exit(.Call(R_igraph_finalizer))\n")
        out.write("  # Function call\n")
        out.write("  res <- .Call(\n")
        if "RC" in spec.ignored_by:
            out.write("    Rx_" + function)
        else:
            out.write("    R_" + function)

        parts = []
        for param in spec.iter_input_parameters():
            type = self.get_type_descriptor(param.type)
            name = get_r_parameter_name(param)
            call = type.get("CALL", name)
            if call:
                call_formatted = call.replace("%I%", name)
                # Add spaces around arithmetic operators
                call_formatted = re.sub(r'(\w+)(\+|\-|\*|/)(\d+)', r'\1 \2 \3', call_formatted)
                parts.append(call_formatted)

        # Format .Call() as multi-line with each argument on its own line
        for part in parts:
            out.write(",\n")
            out.write("    " + part)

        out.write("\n  )\n")

        ## Output conversions
        def handle_output_argument(
            param: ParamSpec,
            realname: Optional[str] = None,
            *,
            iprefix: str = "",
        ):
            if realname is None:
                realname = get_r_parameter_name(param)

            tname = param.type
            t = self.get_type_descriptor(tname)
            outconv = indent(t.get_output_conversion_template_for(param.mode))
            outconv = outconv.replace("%I%", iprefix + realname)
            for i, dep in enumerate(param.dependencies):
                outconv = outconv.replace("%I" + str(i + 1) + "%", dep)

            if re.search("%I[0-9]*%", outconv):
                self.log.error(
                    f"Missing OUT dependency for {tname} {param.name} in function {function}"
                )

            return re.sub("%I[0-9]+%", "", outconv)

        retpars = [param.name for param in spec.iter_output_parameters()]

        if len(retpars) <= 1:
            outconv = [
                handle_output_argument(param, "res") for param in spec.iter_parameters()
            ]
        else:
            outconv = [
                handle_output_argument(param, iprefix="res$")
                for param in spec.iter_parameters()
            ]

        outconv = [o for o in outconv if o != ""]

        if len(retpars) == 0:
            # returning the return value of the function
            rt = self.get_type_descriptor(spec.return_type)
            retconv = indent(rt.get_output_conversion_template_for(ParamMode.OUT))
            retconv = retconv.replace("%I%", "res")
            # TODO: %I1% etc, is not handled here!
            if retconv.strip():
                outconv.append("")
                outconv.append(retconv)
        elif len(retpars) == 1:
            # returning a single output value
            pass
        else:
            # returning a list of output values
            if needs_details_arg:
                # user had the option to switch between the primary or all the
                # output arguments. If we only have a single primary argument,
                # simply return that; otherwise pick the relevant ones from the
                # result list
                pick_details = ["if (!details) {"]
                primary_params = list(spec.iter_primary_output_parameters())
                if len(primary_params) == 1:
                    primary_param = primary_params[0]
                    pick_details.append(f"  res <- res${primary_param.name}")
                else:
                    names = ", ".join(quote(param.name) for param in primary_params)
                    pick_details.append(f"  res <- res[c({names})]")
                pick_details.append("}")
                outconv.extend(indent(line) for line in pick_details)
            else:
                # just use the output arguments as they are
                pass
        out.write("\n".join(outconv) + "\n")

        ## Some graph attributes to add
        if "R" not in spec:
            # Convert legacy "GATTR-R", "GATTR-PARAM-R", "CLASS-R" and "PP-R"
            r_namespace = {}
            for key in ("GATTR", "GATTR-PARAM", "CLASS", "PP"):
                r_key = f"{key}-R"
                if r_key in spec:
                    r_namespace[key] = spec[r_key]
            if r_namespace:
                spec._obj["R"] = r_namespace

        r_spec = spec._obj.get("R", {})

        ## Add graph attributes
        if "GATTR" in r_spec or "GATTR-PARAM" in r_spec:
            gattrs_dict = {}
            lines = []

            gattrs = r_spec.get("GATTR")
            pars = r_spec.get("GATTR-PARAM")

            if isinstance(gattrs, dict):
                gattrs_dict.update(gattrs)
            elif gattrs is not None:
                for item in gattrs.split(","):
                    name, value = item.split(" IS ", 1)
                    name = name.strip()
                    value = value.strip()
                    gattrs_dict[name] = value

            if gattrs_dict:
                lines.extend(
                    f"res${name} <- {val!r}" for name, val in gattrs_dict.items()
                )

            if pars is not None:
                if isinstance(pars, str):
                    pars = pars.split(",")
                for par in pars:
                    par = par.strip()  # Keep snake_case for _impl functions
                    lines.append(f"res${par} <- {par}")

            if lines:
                out.write('  if (igraph_opt("add.params")) {\n')
                for line in lines:
                    out.write(indent(indent(line)) + "\n")
                out.write("  }\n\n")

        ## Set the class if requested
        if "CLASS" in r_spec:
            out.write(f'  class(res) <- "{r_spec["CLASS"]}"\n')

        ## See if there is a postprocessor
        if "PP" in r_spec:
            out.write(f'  res <- {r_spec["PP"]}(res)\n')

        out.write("  res\n}\n\n")


class RCCodeGenerator(SingleBlockCodeGenerator):
    def generate_function(self, function: str, out: IO[str]) -> None:
        # Check types
        self.check_types_of_function(function, errors="error")

        desc = self.get_function_descriptor(function)

        ## Compile the output
        ## This code generator is quite difficult, so we use different
        ## functions to generate the approprite chunks and then
        ## compile them together using a simple template.
        ## See the documentation of each chunk below.
        res = {}
        res["func"] = function
        res["header"] = self.chunk_header(desc)
        res["decl"] = self.chunk_declaration(desc)
        res["inconv"] = self.chunk_inconv(desc)
        res["call"] = self.chunk_call(desc)
        res["outconv"] = self.chunk_outconv(desc)
        res["ret"] = self.chunk_ret(desc)

        # Replace into the template
        text = (
            """
/*-------------------------------------------/
/ %(func)-42s /
/-------------------------------------------*/
%(header)s {
                                        /* Declarations */
%(decl)s
                                        /* Convert input */
%(inconv)s
                                        /* Call igraph */
%(call)s
                                        /* Convert output */
%(outconv)s

%(ret)s
}\n"""
            % res
        )

        out.write(text)

    def chunk_header(self, desc: FunctionDescriptor) -> str:
        """The header. All functions return with a 'SEXP', so this is
        easy. We just take the 'IN' and 'INOUT' arguments, all will
        have type SEXP, and concatenate them by commas. The function name
        is created by prefixing the original name with 'R_'.
        """

        def do_par(spec: ParamSpec) -> str:
            t = self.get_type_descriptor(spec.type)
            if "HEADER" in t:
                if t["HEADER"]:
                    return t["HEADER"].replace("%I%", spec.name)
                else:
                    return ""
            else:
                return spec.name

        inout = [do_par(spec) for spec in desc.iter_input_parameters()]
        inout = ["SEXP " + n for n in inout if n != ""]

        # cpp11 requires an SEXP return value
        return "SEXP R_" + desc.name + "(" + (", ".join(inout) or "void") + ")"

    def chunk_declaration(self, desc: FunctionDescriptor) -> str:
        """There are a couple of things to declare. First a C type is
        needed for every argument, these will be supplied in the C
        igraph call. Then, all 'OUT' arguments need a SEXP variable as
        well, the result will be stored here. The return type
        of the C function also needs to be declared, that comes
        next. The result and names SEXP variables will contain the
        final result, these are last. ('names' is not always used, but
        it is easier to always declare it.)
        """

        def do_par(spec: ParamSpec) -> str:
            type_desc = self.get_type_descriptor(spec.type)
            try:
                decl = type_desc.declare_c_variable(f"c_{spec.name}", mode=spec.mode)
            except NoSuchTypeError:
                return f"/* {spec.name} has no corresponding C type */"

            # An optional input passed by value is only assigned when it is
            # not NULL, and only read when it is not NULL either (see
            # chunk_call()), but the compiler cannot tell that the two
            # Rf_isNull() calls agree and warns with -Wmaybe-uninitialized.
            call = type_desc.get("CALL", "%C%")
            if isinstance(call, dict):
                call = call.get(spec.mode_str, "")
            if (
                spec.is_optional
                and spec.is_input
                and not spec.is_output
                and call == "%C%"
                and decl.endswith(";")
                and "=" not in decl
            ):
                decl = decl[:-1] + " = 0;"
            return decl

        def has_c_type(spec: ParamSpec) -> bool:
            return self.get_type_descriptor(spec.type).get_c_type(spec.mode) is not None

        inout = [do_par(spec) for spec in desc.iter_parameters()]
        # Only the outputs with a C counterpart are converted and returned
        # (see chunk_outconv()); declaring the others leaves unused variables.
        out = [
            f"SEXP {spec.name};"
            for spec in desc.iter_parameters()
            if spec.mode is ParamMode.OUT and has_c_type(spec)
        ]

        all_retpars = list(desc.iter_output_parameters())
        retpars = [spec for spec in all_retpars if has_c_type(spec)]

        return_type_desc = self.get_type_descriptor(desc.return_type)
        if all_retpars or return_type_desc.name in ("VOID", "ERROR"):
            retdecl = ""
        else:
            retdecl = return_type_desc.declare_c_variable("c_result")

        if len(all_retpars) == 0 and desc.return_type == "ERROR":
            res = "\n".join(inout + out + [retdecl])
        elif len(retpars) <= 1:
            res = "\n".join(inout + out + [retdecl] + ["SEXP r_result;"])
        else:
            res = "\n".join(inout + out + [retdecl] + ["SEXP r_result, r_names;"])
        return indent(res)

    def chunk_inconv(self, desc: FunctionDescriptor) -> str:
        """Input conversions. Not only for types with mode 'IN' and
        'INOUT', eg. for 'OUT' vector types we need to allocate the
        required memory here, do all the initializations, etc. Types
        without INCONV fields are ignored. The usual %C%, %I% is
        performed at the end.
        """

        def do_par(param: ParamSpec) -> str:
            cname = "c_" + param.name
            t = self.get_type_descriptor(param.type)

            # Get the template from the type specification
            inconv = t.get_input_conversion_template_for(param.mode)
            c_type = t.get_c_type(mode=param.mode)

            if not inconv and param.is_input and (t.is_enum or t.is_bitfield):
                # If the parameter is an input argument and its type is an
                # enum, we can provide a default conversion: we just cast its
                # numeric value to the right type
                if c_type is not None:
                    inconv = f"%C% = ({c_type}) Rf_asInteger(%I%);"

            if param.is_optional and param.is_input and inconv:
                inconv = optional_wrapper_c(inconv, c_type, param.mode_str)

            # Replace the tokens in the type specification
            for i, dep in enumerate(param.dependencies):
                inconv = inconv.replace("%C" + str(i + 1) + "%", "c_" + dep)

            return indent(inconv).replace("%C%", cname).replace("%I%", param.name)

        inconv = [do_par(param) for param in desc.iter_parameters()]
        inconv = [i for i in inconv if i != ""]

        return "\n".join(inconv)

    def chunk_call(self, desc: FunctionDescriptor) -> str:
        """Every single argument is included, independently of their
        mode. If a type has a 'CALL' field then that is used after the
        usual %C% and %I% substitutions, otherwise the standard 'c_'
        prefixed C argument name is used.
        """

        calls = []
        for param in desc.iter_parameters():
            t = self.get_type_descriptor(param.type)
            type = t.get("CALL", f"c_{param.name}")

            if isinstance(type, dict):
                call = type.get(param.mode_str, "")
            else:
                call = type

            if call:
                if (
                    param.is_optional
                    and param.is_input
                    and not param.is_output
                    and call != "0"
                ):
                    call = f"(Rf_isNull(%I%) ? 0 : {call})"
                call = call.replace("%C%", f"c_{param.name}").replace("%I%", param.name)
                calls.append(call)

        calls = ", ".join(calls)
        res = ""
        # No return type means - return type is igraph_error_t
        if not desc.return_type:
            res = f"  IGRAPH_R_CHECK({desc.name}({calls}));\n"
        else:
            return_type = self.get_type_descriptor(desc.return_type)
            if return_type.name == "ERROR":
                res = f"  IGRAPH_R_CHECK({desc.name}({calls}));\n"
            elif return_type.name == "VOID":
                res = f"  {desc.name}({calls});\n"
            else:
                res = f"  c_result={desc.name}({calls});\n"

        return res

    def chunk_outconv(self, desc: FunctionDescriptor) -> str:
        """The output conversions, this is quite difficult. A function
        may report its results in two ways: by returning it directly
        or by setting a variable to which a pointer was passed. igraph
        usually uses the latter and returns error codes, except for
        some simple functions like 'igraph_vcount()' which cannot
        fail.

        First we add the output conversion for all types. This is
        easy. Note that even 'IN' arguments may have output
        conversion, eg. this is the place to free memory allocated to
        them in the 'INCONV' part.

        Then we check how many 'OUT' or 'INOUT' arguments we
        have. There are three cases. If there is a single such
        argument then that is already converted and we need to return
        that. If there is no such argument then the output of the
        function was returned, so we perform the output conversion for
        the returned type and this will be the result. If there are
        more than one 'OUT' and 'INOUT' arguments then they are
        collected in a named list. The names come from the argument
        names.
        """

        def do_par(param: ParamSpec) -> str:
            cname = f"c_{param.name}"
            t = self.get_type_descriptor(param.type)
            outconv = t.get_output_conversion_template_for(param.mode)

            outconv = indent(outconv)
            for i, dep in enumerate(param.dependencies):
                outconv = outconv.replace("%C" + str(i + 1) + "%", "c_" + dep)

            return outconv.replace("%C%", cname).replace("%I%", param.name)

        outconv = [do_par(param) for param in desc.iter_parameters()]
        outconv = [o for o in outconv if o != ""]

        # Consider only those parameters that have a corresponding declaration
        # in C.
        retpars = []
        for param in desc.iter_output_parameters():
            type_desc = self.get_type_descriptor(param.type)
            if type_desc.get_c_type(param.mode) is not None:
                retpars.append(param)

        if not retpars:
            # return the return value of the function
            rt = self.get_type_descriptor(desc.return_type)
            retconv = indent(rt.get_output_conversion_template_for(ParamMode.OUT))
            retconv = retconv.replace("%C%", "c_result").replace("%I%", "r_result")
            ret = "\n".join(outconv) + "\n" + retconv
        elif len(retpars) == 1:
            # return the single output value
            retconv = "  r_result = " + retpars[0].name + ";"
            ret = "\n".join(outconv) + "\n" + retconv
        else:
            # create a list of output values
            sets = [
                f"  SET_VECTOR_ELT(r_result, {index}, {param.name});"
                for index, param in enumerate(retpars)
            ]
            names = [
                f'  SET_STRING_ELT(r_names, {index}, Rf_mkChar("{param.name_in_higher_level_interface}"));'
                for index, param in enumerate(retpars)
            ]
            ret = "\n".join(
                [
                    f"  PROTECT(r_result=NEW_LIST({len(retpars)}));",
                    f"  PROTECT(r_names=NEW_CHARACTER({len(retpars)}));",
                ]
                + outconv
                + sets
                + names
                + ["  SET_NAMES(r_result, r_names);", f"  UNPROTECT({len(sets) + 1});"]
            )

        return ret

    def chunk_ret(self, desc: FunctionDescriptor) -> str:
        """Create the return statement. Only unprotect and return if one or more output arguments.
        """

        if len(list(desc.iter_output_parameters())) == 0 and desc.return_type == "ERROR":
            # cpp11 requires an SEXP return value
            return "  return(R_NilValue);"

        return "  UNPROTECT(1);\n  return(r_result);"


class RInitCodeGenerator(BlockBasedCodeGenerator):
    def _count_arguments(self, name: str) -> Tuple[int, int]:
        desc = self.get_function_descriptor(name)
        in_args, out_args = 0, 0
        for param in desc.iter_parameters():
            try:
                type_spec = self.get_type_descriptor(param.type)
            except NoSuchTypeError:
                # param should probably be included in the function header
                type_spec = None
            if (
                type_spec is None
                or "HEADER" not in type_spec
                or type_spec.get("HEADER") is not None
            ):
                if param.is_input:
                    in_args += 1
                if param.is_output:
                    out_args += 1
        return in_args, out_args

    def generate_declarations_block(self, out: IO[str]) -> None:
        for name in self.iter_functions():
            self.generate_declaration(name, out)

    def generate_declaration(self, name: str, out: IO[str]) -> None:
        num_input_args, num_output_args = self._count_arguments(name)

        # One output argument is used for the return value. The default generated
        # R wrapper only uses the first output argument.
        num_r_args = num_input_args

        args = ", ".join(["SEXP"] * num_r_args) or "void"
        out.write(f"extern SEXP R_{name}({args});\n")

    def generate_function(self, name: str, out: IO[str]) -> None:
        num_input_args, num_output_args = self._count_arguments(name)
        num_r_args = "{:>2}".format(num_input_args)
        padding = " " * (50 - len(name))
        out.write(
            f'    {{"R_{name}",{padding}(DL_FUNC) &R_{name},{padding}{num_r_args}}},\n'
        )

    def iter_functions(self, include_ignored: bool = False) -> Iterable[str]:
        return sorted(super().iter_functions(include_ignored=include_ignored))
