#   IGraph R package
#   Copyright (C) 2003-2012  Gabor Csardi <csardi.gabor@gmail.com>
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
###################################################################

# Rendering indirection.
#
# Drawing code emits primitives through the i.r_*() dispatchers instead of
# calling base graphics directly. The dispatchers forward to the "current"
# renderer, a small list of closures held in i.render_state. The default base
# renderer simply calls the corresponding base-graphics function, so on-screen
# output is unchanged. A recording / SVG renderer (added in a later step) can
# capture the same primitive stream to build a backend-neutral draw list.

i.render_state <- new.env(parent = emptyenv())
i.render_state$cur <- NULL

# The base renderer: each method draws with the matching base-graphics call.
i.renderer_base <- function() {
  list(
    init_canvas = function(
      xlim,
      ylim,
      xlab,
      ylab,
      axes,
      frame.plot,
      asp,
      main,
      sub
    ) {
      graphics::plot(
        0,
        0,
        type = "n",
        xlab = xlab,
        ylab = ylab,
        xlim = xlim,
        ylim = ylim,
        axes = axes,
        frame.plot = if (is.null(frame.plot)) axes else frame.plot,
        asp = asp,
        main = main,
        sub = sub
      )
    },
    segments = function(
      x0,
      y0,
      x1,
      y1,
      col = graphics::par("fg"),
      lwd = 1,
      lty = 1
    ) {
      graphics::segments(x0, y0, x1, y1, col = col, lwd = lwd, lty = lty)
    },
    polyline = function(
      x,
      y = NULL,
      col = graphics::par("fg"),
      lwd = 1,
      lty = 1
    ) {
      graphics::lines(x, y, col = col, lwd = lwd, lty = lty)
    },
    polygon = function(
      x,
      y,
      col = NA,
      border = NULL,
      lwd = 1,
      lty = 1,
      density = NULL,
      angle = 45,
      ...
    ) {
      graphics::polygon(
        x,
        y,
        col = col,
        border = border,
        lwd = lwd,
        lty = lty,
        density = density,
        angle = angle,
        ...
      )
    },
    xspline = function(x, y = NULL, shape, open, col, border, lwd) {
      graphics::xspline(
        x,
        y,
        shape = shape,
        open = open,
        col = col,
        border = border,
        lwd = lwd
      )
    },
    text = function(x, y, labels, col, family, font, cex, srt = 0, adj = NULL) {
      graphics::text(
        x,
        y,
        labels = labels,
        col = col,
        family = family,
        font = font,
        cex = cex,
        srt = srt,
        adj = adj
      )
    },
    # One symbols() call. `kind` is "circles", "squares" or "rectangles"; `dim`
    # is the matching size spec (vector, or 2-column matrix for rectangles).
    symbols = function(kind, x, y, dim, bg, fg, lwd) {
      args <- list(
        x = x,
        y = y,
        bg = bg,
        fg = fg,
        lwd = lwd,
        add = TRUE,
        inches = FALSE
      )
      args[[kind]] <- dim
      do.call(graphics::symbols, args)
    },
    raster = function(image, xleft, ybottom, xright, ytop) {
      graphics::rasterImage(image, xleft, ybottom, xright, ytop)
    },
    # Grouping hooks for backends that tag elements (e.g. SVG ids); the base
    # renderer ignores them.
    group_begin = function(type, id, title = NULL) invisible(NULL),
    group_end = function() invisible(NULL)
  )
}

# The current renderer, defaulting to base on first use.
i.cur_renderer <- function() {
  if (is.null(i.render_state$cur)) {
    i.render_state$cur <- i.renderer_base()
  }
  i.render_state$cur
}

# Evaluate `expr` with `renderer` installed as the current renderer.
i.with_renderer <- function(renderer, expr) {
  old <- i.render_state$cur
  i.render_state$cur <- renderer
  on.exit(i.render_state$cur <- old, add = TRUE)
  force(expr)
}

# --- dispatchers -------------------------------------------------------------
i.r_init_canvas <- function(...) i.cur_renderer()$init_canvas(...)
i.r_segments <- function(...) i.cur_renderer()$segments(...)
i.r_polyline <- function(...) i.cur_renderer()$polyline(...)
i.r_polygon <- function(...) i.cur_renderer()$polygon(...)
i.r_xspline <- function(...) i.cur_renderer()$xspline(...)
i.r_text <- function(...) i.cur_renderer()$text(...)
i.r_symbols <- function(...) i.cur_renderer()$symbols(...)
i.r_raster <- function(...) i.cur_renderer()$raster(...)
i.r_group_begin <- function(...) i.cur_renderer()$group_begin(...)
i.r_group_end <- function(...) i.cur_renderer()$group_end(...)

###################################################################
# Recording renderer + SVG writer
###################################################################

# Canonicalise a colour vector to "#RRGGBBAA" hex (resolving palette indices and
# names against the active device), keeping NA as NA. Self-contained output.
i.col_to_hex <- function(col) {
  if (is.null(col)) {
    return(NA_character_)
  }
  out <- rep(NA_character_, length(col))
  ok <- !is.na(col)
  if (any(ok)) {
    m <- grDevices::col2rgb(col[ok], alpha = TRUE)
    out[ok] <- grDevices::rgb(
      m[1, ],
      m[2, ],
      m[3, ],
      m[4, ],
      maxColorValue = 255
    )
  }
  out
}

# A renderer that records primitives into a backend-neutral draw list instead of
# drawing. init_canvas still sets up the coordinate system on the (offscreen)
# device so geometry that reads par("usr")/xyinch() resolves correctly; nothing
# else is drawn. Colours are canonicalised to hex at record time. The current
# group (set by group_begin/end) is attached to each primitive.
i.renderer_record <- function() {
  st <- new.env(parent = emptyenv())
  st$prims <- list()
  st$canvas <- NULL
  st$group <- NULL
  add <- function(p) {
    p$group <- st$group
    # The coordinate frame in effect: guides are drawn in a region of their own,
    # with their own user coordinates.
    p$frame <- i.current_frame()
    st$prims[[length(st$prims) + 1L]] <- p
  }
  base <- i.renderer_base()
  list(
    .state = st,
    init_canvas = function(
      xlim,
      ylim,
      xlab,
      ylab,
      axes,
      frame.plot,
      asp,
      main,
      sub
    ) {
      # establish the coordinate system (discarded device); record the range
      base$init_canvas(xlim, ylim, "", "", FALSE, FALSE, asp, "", "")
      st$canvas <- i.current_frame()
    },
    segments = function(x0, y0, x1, y1, col = NA, lwd = 1, lty = 1) {
      add(list(
        type = "segments",
        x0 = x0,
        y0 = y0,
        x1 = x1,
        y1 = y1,
        col = i.col_to_hex(col),
        lwd = lwd,
        lty = lty
      ))
    },
    polyline = function(x, y = NULL, col = NA, lwd = 1, lty = 1) {
      xy <- grDevices::xy.coords(x, y)
      add(list(
        type = "polyline",
        x = xy$x,
        y = xy$y,
        col = i.col_to_hex(col),
        lwd = lwd,
        lty = lty
      ))
    },
    polygon = function(
      x,
      y = NULL,
      col = NA,
      border = NULL,
      lwd = 1,
      lty = 1,
      density = NULL,
      angle = 45,
      ...
    ) {
      xy <- grDevices::xy.coords(x, y)
      add(list(
        type = "polygon",
        x = xy$x,
        y = xy$y,
        col = i.col_to_hex(col),
        border = i.col_to_hex(border),
        lwd = lwd,
        lty = lty
      ))
    },
    xspline = function(
      x,
      y = NULL,
      shape,
      open,
      col = NA,
      border = NA,
      lwd = 1
    ) {
      pts <- graphics::xspline(x, y, shape = shape, open = open, draw = FALSE)
      add(list(
        type = "polygon",
        x = pts$x,
        y = pts$y,
        col = i.col_to_hex(col),
        border = i.col_to_hex(border),
        lwd = lwd
      ))
    },
    text = function(
      x,
      y,
      labels,
      col = NA,
      family = "",
      font = 1,
      cex = 1,
      srt = 0,
      adj = NULL
    ) {
      add(list(
        type = "text",
        x = x,
        y = y,
        labels = labels,
        col = i.col_to_hex(col),
        family = family,
        font = font,
        cex = cex,
        srt = srt,
        adj = adj
      ))
    },
    symbols = function(kind, x, y, dim, bg = NA, fg = NA, lwd = 1) {
      add(list(
        type = "symbols",
        kind = kind,
        x = x,
        y = y,
        dim = dim,
        bg = i.col_to_hex(bg),
        fg = i.col_to_hex(fg),
        lwd = lwd
      ))
    },
    raster = function(image, xleft, ybottom, xright, ytop) {
      add(list(
        type = "raster",
        xleft = xleft,
        ybottom = ybottom,
        xright = xright,
        ytop = ytop
      ))
    },
    group_begin = function(type, id = NULL, title = NULL) {
      st$group <- list(type = type, id = id, title = title)
    },
    group_end = function() {
      st$group <- NULL
    }
  )
}

# ---- SVG writer -------------------------------------------------------------

# The current user coordinates and where they sit on the page (as fractions of
# the device), for mapping recorded primitives to SVG pixels.
i.current_frame <- function() {
  usr <- graphics::par("usr")
  list(
    usr = usr,
    ndc = c(
      graphics::grconvertX(usr[1:2], "user", "ndc"),
      graphics::grconvertY(usr[3:4], "user", "ndc")
    )
  )
}

i.lty_blank <- function(lty) {
  isTRUE(lty %in% list(0, "0", "blank"))
}

# An SVG stroke-dasharray attribute for an R line type: the named types and
# integer codes 1-6 map to their dash patterns, and hex strings such as "44"
# are read as on/off lengths in units of the line width, as R does.
i.svg_dash <- function(lty, lwd) {
  if (is.null(lty) || length(lty) == 0 || is.na(lty)) {
    return("")
  }
  named <- c(
    solid = "",
    dashed = "44",
    dotted = "13",
    dotdash = "1343",
    longdash = "73",
    twodash = "2262"
  )
  if (is.numeric(lty)) {
    lty <- names(named)[[(lty - 1) %% 6 + 1]]
  }
  pattern <- if (lty %in% names(named)) named[[lty]] else lty
  if (!nzchar(pattern) || !grepl("^[0-9A-Fa-f]+$", pattern)) {
    return("")
  }
  units <- strtoi(strsplit(pattern, "")[[1]], 16L)
  sprintf(
    " stroke-dasharray='%s'",
    paste(format(units * max(lwd, 1), trim = TRUE), collapse = " ")
  )
}

i.svg_font_family <- function(family) {
  if (is.null(family) || length(family) == 0) {
    return("sans-serif")
  }
  family <- as.character(family)
  family[is.na(family) | family %in% c("", "sans")] <- "sans-serif"
  family[family == "mono"] <- "monospace"
  i.svg_attr_esc(family)
}

# SVG font attributes for an R font face: 2 bold, 3 italic, 4 bold italic.
i.svg_font_face <- function(font) {
  switch(
    as.character(font),
    "2" = " font-weight='bold'",
    "3" = " font-style='italic'",
    "4" = " font-weight='bold' font-style='italic'",
    ""
  )
}

i.svg_attr_esc <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub("'", "&apos;", x, fixed = TRUE)
}

# SVG colour + opacity from an "#RRGGBBAA" hex; returns c(fill, opacity).
i.svg_col <- function(hex) {
  if (length(hex) == 0 || is.na(hex)) {
    return(c("none", "1"))
  }
  if (nchar(hex) >= 9) {
    a <- strtoi(substr(hex, 8, 9), 16L) / 255
    c(substr(hex, 1, 7), format(round(a, 3)))
  } else {
    c(hex, "1")
  }
}

# Build an SVG document string from a recorded draw list. `wpx`/`hpx` are the
# pixel canvas size; primitives (in user coords) are mapped via the recorded
# usr range with the y axis flipped. Vertices get per-element ids/titles; edges
# are wrapped per-edge group; everything else is grouped by phase.
i.svg_from_record <- function(state, wpx, hpx) {
  # Each primitive carries the frame it was drawn in: its user coordinates
  # `usr` and where they sit on the page (`ndc`). Mapping through the plot
  # region rather than the whole canvas keeps the margins, and keeps one scale
  # for x and y, as on the device.
  usr <- ndc <- sxr <- syr <- NULL
  set_frame <- function(frame) {
    if (is.null(frame)) {
      frame <- state$canvas
    }
    if (is.null(frame)) {
      frame <- list(usr = c(-1, 1, -1, 1), ndc = c(0, 1, 0, 1))
    }
    usr <<- frame$usr
    ndc <<- frame$ndc
    sxr <<- wpx * diff(ndc[1:2]) / diff(usr[1:2])
    syr <<- hpx * diff(ndc[3:4]) / diff(usr[3:4])
  }
  X <- function(x) wpx * ndc[1] + (x - usr[1]) * sxr
  Y <- function(y) hpx - (hpx * ndc[3] + (y - usr[3]) * syr)
  S <- function(s) s * sxr # user-length -> px (x scale)

  pts_str <- function(x, y) {
    paste(sprintf("%.2f,%.2f", X(x), Y(y)), collapse = " ")
  }
  stroke <- function(hex, lwd, lty = 1) {
    sc <- i.svg_col(hex)
    if (identical(sc[1], "none") || i.lty_blank(lty)) {
      return("stroke='none'")
    }
    paste0(
      sprintf(
        "stroke='%s' stroke-opacity='%s' stroke-width='%.2f'",
        sc[1],
        sc[2],
        max(lwd, 0.1)
      ),
      i.svg_dash(lty, lwd)
    )
  }
  fillattr <- function(hex) {
    fc <- i.svg_col(hex)
    sprintf("fill='%s' fill-opacity='%s'", fc[1], fc[2])
  }

  one <- function(p) {
    # returns a character vector of SVG element strings
    switch(
      p$type,
      segments = {
        n <- length(p$x0)
        col <- rep(p$col, length.out = n)
        lwd <- rep(p$lwd, length.out = n)
        lty <- rep(p$lty, length.out = n)
        vapply(
          seq_len(n),
          function(k) {
            sprintf(
              "<line x1='%.2f' y1='%.2f' x2='%.2f' y2='%.2f' %s fill='none'/>",
              X(p$x0[k]),
              Y(p$y0[k]),
              X(p$x1[k]),
              Y(p$y1[k]),
              stroke(col[k], lwd[k], lty[k])
            )
          },
          character(1)
        )
      },
      polyline = sprintf(
        "<polyline points='%s' fill='none' %s/>",
        pts_str(p$x, p$y),
        stroke(p$col[1], p$lwd[1], p$lty[1])
      ),
      polygon = sprintf(
        "<polygon points='%s' %s %s/>",
        pts_str(p$x, p$y),
        fillattr(p$col[1]),
        stroke(p$border[1], p$lwd[1], p$lty[1])
      ),
      text = {
        n <- length(p$x)
        col <- rep(p$col, length.out = n)
        cex <- rep(p$cex, length.out = n)
        family <- rep(i.svg_font_family(p$family), length.out = n)
        font <- rep(if (is.null(p$font)) 1 else p$font, length.out = n)
        adj <- if (is.null(p$adj)) 0.5 else p$adj[1]
        anchor <- c("start", "middle", "end")[findInterval(
          adj,
          c(-Inf, 0.25, 0.75, Inf)
        )]
        lab <- rep(as.character(p$labels), length.out = n)
        keep <- which(!is.na(lab) & nzchar(lab)) # base skips NA/empty labels
        vapply(
          keep,
          function(k) {
            rot <- if (p$srt != 0) {
              sprintf(
                " transform='rotate(%.2f %.2f %.2f)'",
                -p$srt,
                X(p$x[k]),
                Y(p$y[k])
              )
            } else {
              ""
            }
            fc <- i.svg_col(col[k])
            sprintf(
              "<text x='%.2f' y='%.2f' font-size='%.1f' font-family='%s'%s text-anchor='%s' dominant-baseline='central' fill='%s' fill-opacity='%s'%s>%s</text>",
              X(p$x[k]),
              Y(p$y[k]),
              cex[k] * 12,
              family[k],
              i.svg_font_face(font[k]),
              anchor,
              fc[1],
              fc[2],
              rot,
              i.svg_attr_esc(lab[k])
            )
          },
          character(1)
        )
      },
      symbols = {
        n <- length(p$x)
        bg <- rep(p$bg, length.out = n)
        fg <- rep(p$fg, length.out = n)
        out <- character(n)
        for (k in seq_len(n)) {
          shp <- if (p$kind == "circles") {
            sprintf(
              "<circle cx='%.2f' cy='%.2f' r='%.2f' %s %s/>",
              X(p$x[k]),
              Y(p$y[k]),
              S(p$dim[k]),
              fillattr(bg[k]),
              stroke(fg[k], p$lwd)
            )
          } else if (p$kind == "squares") {
            h <- p$dim[k] / 2
            sprintf(
              "<rect x='%.2f' y='%.2f' width='%.2f' height='%.2f' %s %s/>",
              X(p$x[k] - h),
              Y(p$y[k] + h),
              S(p$dim[k]),
              S(p$dim[k]),
              fillattr(bg[k]),
              stroke(fg[k], p$lwd)
            )
          } else {
            # rectangles: dim is n x 2 (full width, height)
            w <- if (is.matrix(p$dim)) p$dim[k, 1] else p$dim[1]
            hh <- if (is.matrix(p$dim)) p$dim[k, 2] else p$dim[2]
            sprintf(
              "<rect x='%.2f' y='%.2f' width='%.2f' height='%.2f' %s %s/>",
              X(p$x[k] - w / 2),
              Y(p$y[k] + hh / 2),
              S(w),
              S(hh),
              fillattr(bg[k]),
              stroke(fg[k], p$lwd)
            )
          }
          out[k] <- shp
        }
        out
      },
      raster = sprintf(
        # v1 placeholder for sphere/raster shapes
        "<rect x='%.2f' y='%.2f' width='%.2f' height='%.2f' fill='#cccccc' stroke='#888888'/>",
        X(p$xleft),
        Y(p$ytop),
        S(p$xright - p$xleft),
        S(p$ytop - p$ybottom)
      ),
      character(0)
    )
  }

  body <- character(0)
  prims <- state$prims
  cur_key <- NA_character_
  open_g <- FALSE

  group_key <- function(g) {
    if (is.null(g)) "" else paste0(g$type, ":", if (is.null(g$id)) "" else g$id)
  }

  for (p in prims) {
    g <- p$group
    key <- group_key(g)
    if (!identical(key, cur_key)) {
      if (open_g) {
        body <- c(body, "</g>")
        open_g <- FALSE
      }
      if (!is.null(g)) {
        if (identical(g$type, "vertex")) {
          ttl <- if (!is.null(g$title) && !is.na(g$title)) {
            sprintf("<title>%s</title>", i.svg_attr_esc(as.character(g$title)))
          } else {
            ""
          }
          body <- c(
            body,
            sprintf(
              "<g id='vertex-%s' class='igraph-vertex'>%s",
              as.character(g$id),
              ttl
            )
          )
        } else if (identical(g$type, "edge")) {
          ttl <- if (!is.null(g$title)) {
            sprintf("<title>%s</title>", i.svg_attr_esc(as.character(g$title)))
          } else {
            ""
          }
          body <- c(body, sprintf("<g id='edge-%s' class='igraph-edge'>%s", as.character(g$id), ttl))
        } else {
          body <- c(body, sprintf("<g class='igraph-%s'>", g$type))
        }
        open_g <- TRUE
      }
      cur_key <- key
    }
    set_frame(p$frame)
    body <- c(body, one(p))
  }
  if (open_g) {
    body <- c(body, "</g>")
  }

  c(
    sprintf("<svg xmlns='http://www.w3.org/2000/svg' width='%d' height='%d' viewBox='0 0 %d %d'>", wpx, hpx, wpx, hpx),
    "<rect width='100%' height='100%' fill='white'/>",
    body,
    "</svg>"
  )
}

#' Render a graph to SVG
#'
#' `as_svg()` draws a graph to a standalone SVG string using the same geometry
#' as [plot.igraph()], but emits per-vertex `<g id="vertex-N">` groups with
#' `<title>` tooltips (and per-edge groups), giving lightweight interactivity
#' (hover) with no JavaScript. It accepts the usual plotting parameters via
#' `...`.
#'
#' Vertices, edges (all styles, with their line types), arrowheads, labels
#' (with their font family and face), mark groups, pie shapes and the legends
#' of [scale_vertex_color()] and friends are rendered; `sphere`/`raster` vertex
#' shapes are drawn as a placeholder box in this version. Axes, titles and
#' frames are not included.
#'
#' @param graph The graph to plot.
#' @param ... Plotting parameters passed to [plot.igraph()].
#' @param file Optional path to write the SVG to. If `NULL` (default) the SVG
#'   string is returned invisibly.
#' @param width,height Size in inches (the SVG is `width*72` x `height*72` px).
#' @param tooltips Optional vertex attribute name to use for the `<title>`
#'   tooltips; defaults to the vertex `name` attribute (or vertex index).
#' @return The SVG string, invisibly (also written to `file` if given).
#' @export
as_svg <- function(
  graph,
  ...,
  file = NULL,
  width = 7,
  height = 7,
  tooltips = NULL
) {
  ensure_igraph(graph)

  titles <- if (!is.null(tooltips)) {
    as.character(vertex_attr(graph, tooltips))
  } else if ("name" %in% vertex_attr_names(graph)) {
    as.character(V(graph)$name)
  } else {
    as.character(seq_len(vcount(graph)))
  }

  rec <- i.renderer_record()
  old_dev <- grDevices::dev.cur()
  grDevices::pdf(NULL, width = width, height = height)
  rec_dev <- grDevices::dev.cur()
  on.exit(
    {
      grDevices::dev.off(rec_dev)
      if (old_dev > 1) grDevices::dev.set(old_dev)
    },
    add = TRUE
  )

  # plot.igraph() reads i.render_state$vertex_titles to title the per-vertex SVG
  # groups; set it here (and reset on exit) rather than inside i.with_renderer().
  i.render_state$vertex_titles <- titles
  on.exit(i.render_state$vertex_titles <- NULL, add = TRUE)
  i.with_renderer(rec, plot(graph, ...))

  svg <- i.svg_from_record(
    rec$.state,
    wpx = round(width * 72),
    hpx = round(height * 72)
  )
  svg <- paste(svg, collapse = "\n")
  if (!is.null(file)) {
    writeLines(svg, file)
  }
  invisible(svg)
}
