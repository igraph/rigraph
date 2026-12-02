#   IGraph R package
#   Copyright (C) 2003-2012  Gabor Csardi <csardi.gabor@gmail.com>
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
###################################################################

# Scales: map a data vector to a plotting aesthetic (colour or size) AND record
# a "guide" describing the mapping, so that plot.igraph() can
# draw a matching legend or colorbar. A scale is passed to an existing argument,
# e.g. plot(g, vertex.color = scale_vertex_color(V(g)$type)). A scale records
# whether it is meant for a vertex or an edge argument (`target`) and the
# function that made it (`fn`, for messages).

new_igraph_scale <- function(values, guide, target, fn) {
  structure(
    list(values = values, guide = guide, target = target, fn = fn),
    class = "igraph_scale"
  )
}

is_igraph_scale <- function(x) inherits(x, "igraph_scale")

#' Map data to vertex or edge colours with an automatic legend
#'
#' `scale_vertex_color()` and `scale_edge_color()` map a data vector to
#' colours and record the mapping so that [plot.igraph()] draws a matching
#' guide. Pass the result to a colour argument of the matching kind, e.g.
#' `plot(g, vertex.color = scale_vertex_color(V(g)$group))` or
#' `plot(g, edge.color = scale_edge_color(E(g)$type))`.
#'
#' A non-numeric `x` (factor, character, logical) produces a discrete mapping
#' and a categorical legend; a numeric `x` produces a continuous mapping (a
#' colour ramp) and a colorbar.
#'
#' @param x The data vector to map. Its length must be 1 or the number of
#'   vertices (edges) of the graph it is used with.
#' @inheritParams rlang::args_dots_empty
#' @param palette Colours to map to. For discrete `x`, a vector of colours (one
#'   per level, recycled); defaults to [categorical_pal()]. For numeric `x`, the
#'   anchor colours of the ramp; defaults to [sequential_pal()].
#' @param na_value Colour used for `NA` entries in `x` (and, for numeric `x`,
#'   infinite ones).
#' @param name Optional guide title; defaults to the name of the argument the
#'   scale is assigned to (e.g. `"vertex.color"`).
#' @return An `igraph_scale` object.
#' @family scales
#' @export
#' @examples
#' g <- make_graph("Zachary")
#' V(g)$faction <- ifelse(seq_len(vcount(g)) <= 17, "A", "B")
#' plot(g, vertex.color = scale_vertex_color(V(g)$faction))
#' plot(g, vertex.color = scale_vertex_color(degree(g), name = "Degree"))
scale_vertex_color <- function(
  x,
  ...,
  palette = NULL,
  na_value = "grey70",
  name = NULL
) {
  rlang::check_dots_empty()
  i.scale_color(x, palette, na_value, name, "vertex", "scale_vertex_color")
}

#' @rdname scale_vertex_color
#' @export
scale_edge_color <- function(
  x,
  ...,
  palette = NULL,
  na_value = "grey70",
  name = NULL
) {
  rlang::check_dots_empty()
  i.scale_color(x, palette, na_value, name, "edge", "scale_edge_color")
}

i.scale_color <- function(x, palette, na_value, name, target, fn) {
  n <- length(x)
  na <- is.na(x)

  if (is.numeric(x)) {
    ramp_cols <- if (is.null(palette)) sequential_pal(9) else palette
    # Infinite values cannot be placed on the ramp either.
    na <- !is.finite(x)
    rng <- if (all(na)) c(0, 0) else range(x[!na])
    norm <- if (diff(rng) == 0) {
      rep(0.5, n)
    } else {
      (x - rng[1]) / (rng[2] - rng[1])
    }
    vals <- rep(na_value, n)
    if (any(!na)) {
      m <- grDevices::colorRamp(ramp_cols)(norm[!na])
      vals[!na] <- grDevices::rgb(m[, 1], m[, 2], m[, 3], maxColorValue = 255)
    }
    guide <- if (any(!na)) {
      list(
        aesthetic = "color",
        type = "continuous",
        name = name,
        limits = rng,
        ramp = ramp_cols
      )
    }
  } else {
    xc <- as.character(x)
    levels <- if (is.factor(x)) {
      lv <- levels(x)
      lv[lv %in% xc]
    } else {
      sort(unique(xc[!na]))
    }
    cols <- if (length(levels) == 0) {
      character()
    } else if (is.null(palette)) {
      categorical_pal(length(levels))
    } else {
      palette
    }
    cols <- rep(cols, length.out = length(levels))
    map <- stats::setNames(cols, levels)
    vals <- unname(map[xc])
    vals[is.na(vals)] <- na_value
    guide <- list(
      aesthetic = "color",
      type = "discrete",
      name = name,
      labels = levels,
      colors = cols
    )
  }

  new_igraph_scale(vals, guide, target, fn)
}

#' Map data to vertex sizes or edge widths with an automatic legend
#'
#' `scale_vertex_size()` and `scale_edge_width()` linearly map a numeric data
#' vector to a size range and record the mapping so that [plot.igraph()] draws a
#' matching legend. Pass the result to `vertex.size` or `edge.width`, e.g.
#' `plot(g, vertex.size = scale_vertex_size(degree(g)))`.
#'
#' @param x A numeric data vector to map. Its length must be 1 or the number of
#'   vertices (edges) of the graph it is used with.
#' @inheritParams rlang::args_dots_empty
#' @param range Numeric length-2 vector giving the output size range.
#' @param na_value Size used for `NA` entries in `x`, and for entries that the
#'   transformation maps to a non-finite value (such as `0` under `"log"`).
#'   Defaults to the smallest size of `range`.
#' @param name Optional guide title; defaults to the argument name.
#' @param trans Optional transformation applied to `x` before rescaling, given
#'   as a function or its name (e.g. `"sqrt"`, `"log"`). For `"log"`,
#'   `"log2"`, `"log10"` and `"sqrt"`, the legend uses breaks that are evenly
#'   spaced on the transformed scale.
#' @return An `igraph_scale` object.
#' @family scales
#' @export
#' @examples
#' g <- sample_pa(50, m = 2, directed = FALSE)
#' plot(g, vertex.size = scale_vertex_size(degree(g)), vertex.label = NA)
#' E(g)$weight <- runif(ecount(g))
#' plot(g, edge.width = scale_edge_width(E(g)$weight), vertex.label = NA)
scale_vertex_size <- function(
  x,
  ...,
  range = c(2, 15),
  na_value = range[1],
  name = NULL,
  trans = NULL
) {
  rlang::check_dots_empty()
  i.scale_size(x, range, na_value, name, trans, "vertex", "scale_vertex_size")
}

#' @rdname scale_vertex_size
#' @export
scale_edge_width <- function(
  x,
  ...,
  range = c(0.5, 6),
  na_value = range[1],
  name = NULL,
  trans = NULL
) {
  rlang::check_dots_empty()
  i.scale_size(x, range, na_value, name, trans, "edge", "scale_edge_width")
}

i.scale_size <- function(x, range, na_value, name, trans, target, fn) {
  if (!is.numeric(x)) {
    cli::cli_abort("{.arg x} must be numeric for {.fn {fn}}.", call = NULL)
  }
  tfun <- if (is.null(trans)) identity else match.fun(trans)
  xt <- tfun(x)
  # NA, and values the transformation cannot place (log(0) = -Inf), get
  # `na_value`: a non-finite size would break the plot's limits.
  na <- !is.finite(xt)
  rng <- if (all(na)) c(0, 0) else range(xt[!na])

  rescale <- function(v) {
    if (diff(rng) == 0) {
      rep(mean(range), length(v))
    } else {
      (v - rng[1]) / (rng[2] - rng[1]) * (range[2] - range[1]) + range[1]
    }
  }

  vals <- rescale(xt)
  vals[na] <- na_value

  breaks <- i.scale_breaks(x[!na], trans)
  breaks <- breaks[is.finite(tfun(breaks))]
  guide <- list(
    aesthetic = if (target == "vertex") "size" else "width",
    type = "discrete",
    name = name,
    labels = format(breaks, trim = TRUE),
    sizes = rescale(tfun(breaks))
  )

  new_igraph_scale(vals, guide, target, fn)
}

# Legend breaks for the finite data `x`: three or so round values within its
# range. For the log family and `sqrt`, the breaks are evenly spaced on the
# transformed scale (1, 10, 100, ... for logs); other transformations use
# breaks that are round on the data scale.
i.scale_breaks <- function(x, trans) {
  if (length(x) == 0) {
    return(numeric())
  }
  rng <- range(x)
  trans_name <- if (is.character(trans)) trans else ""
  breaks <- if (trans_name %in% c("log", "log2", "log10") && rng[1] > 0) {
    exps <- log10(rng)
    if (diff(exps) >= 1) {
      10^seq(ceiling(exps[1]), floor(exps[2]))
    } else {
      pretty(rng, n = 3)
    }
  } else if (trans_name == "sqrt" && rng[1] >= 0) {
    pretty(sqrt(rng), n = 3)^2
  } else {
    pretty(rng, n = 3)
  }
  breaks[breaks >= rng[1] & breaks <= rng[2]]
}

# Replace any igraph_scale arguments in `dots` with their resolved `values`, and
# collect the guides (titling each with the argument name unless the scale set a
# name). Must run before i.parse.plot.params(), whose rep() recycling would strip
# the scale class/attributes.
i.apply_scales <- function(dots, call = rlang::caller_env()) {
  guides <- list()
  for (nm in names(dots)) {
    val <- dots[[nm]]
    if (is_igraph_scale(val)) {
      if (!startsWith(nm, paste0(val$target, "."))) {
        cli::cli_abort(
          c(
            "{.fn {val$fn}} is for {val$target} arguments, not for {.arg {nm}}.",
            i = "Pass it to one of the {.code {val$target}.*} arguments."
          ),
          call = call
        )
      }
      guide <- val$guide
      # No guide when there is nothing to show: no finite data, or a discrete
      # guide without entries.
      if (
        !is.null(guide) &&
          (guide$type == "continuous" || length(guide$labels) > 0)
      ) {
        if (is.null(guide$name)) {
          guide$name <- nm
        }
        guides[[length(guides) + 1L]] <- guide
      }
      dots[[nm]] <- val$values
    }
  }
  list(dots = dots, guides = guides)
}


# Map the `legend` argument to a margin side. TRUE -> "right"; "right"/"left"/
# "top"/"bottom" are used directly; corner keywords map to the nearest side.
# Returns NULL when there is nothing to draw.
i.legend_side <- function(legend, guides) {
  if (isFALSE(legend) || length(guides) == 0) {
    return(NULL)
  }
  if (isTRUE(legend)) {
    return("right")
  }
  pos <- as.character(legend)[1]
  if (pos %in% c("right", "left", "top", "bottom")) {
    return(pos)
  }
  if (grepl("left", pos)) {
    return("left")
  }
  if (grepl("right", pos)) {
    return("right")
  }
  if (grepl("top", pos)) {
    return("top")
  }
  if (grepl("bottom", pos)) {
    return("bottom")
  }
  "right"
}

# Split the plot region `plt` (as fractions of the figure region, see
# `par("plt")`) into a region for the graph and one for the guides.
i.legend_plt <- function(side, plt) {
  frac_v <- 0.22 # width fraction for a left/right guide
  frac_h <- 0.18 # height fraction for a top/bottom guide
  x <- plt[1:2]
  y <- plt[3:4]
  xs <- x[1] + (1 - frac_v) * diff(x)
  xl <- x[1] + frac_v * diff(x)
  yt <- y[1] + (1 - frac_h) * diff(y)
  yb <- y[1] + frac_h * diff(y)
  switch(
    side,
    right = list(plot = c(x[1], xs, y), guide = c(xs, x[2], y)),
    left = list(plot = c(xl, x[2], y), guide = c(x[1], xl, y)),
    top = list(plot = c(x, y[1], yt), guide = c(x, yt, y[2])),
    bottom = list(plot = c(x, yb, y[2]), guide = c(x, y[1], yb))
  )
}

# User coordinates for plot region `plt` such that the coordinates `usr`,
# which were set up for the plot region `sub`, keep their position.
i.usr_for_plt <- function(usr, sub, plt) {
  extend <- function(u, s, p) {
    per <- diff(u) / diff(s)
    c(u[1] - (s[1] - p[1]) * per, u[2] + (p[2] - s[2]) * per)
  }
  c(extend(usr[1:2], sub[1:2], plt[1:2]), extend(usr[3:4], sub[3:4], plt[3:4]))
}

# Draw the guides in the current plot region (set by the caller via par(plt)).
# A fresh [0, 1] x [0, 1] window is set up and the guides are centred in it:
# stacked vertically for left/right, laid out in a row for top/bottom (with each
# guide's own entries arranged horizontally).
i.draw_guides_region <- function(guides, side) {
  graphics::plot.new()
  graphics::plot.window(xlim = c(0, 1), ylim = c(0, 1), xaxs = "i", yaxs = "i")
  old_xpd <- graphics::par(xpd = NA)
  on.exit(graphics::par(old_xpd), add = TRUE)

  horiz <- side %in% c("top", "bottom")
  # Measure each guide first so the whole stack can be centred.
  rects <- lapply(guides, function(g) {
    i.guide_draw(g, 0.5, 0.5, 0.5, 0.5, horiz, plot = FALSE)
  })
  gap <- 0.04

  if (horiz) {
    ws <- vapply(rects, function(r) r$w, numeric(1))
    total <- sum(ws) + gap * max(0, length(guides) - 1)
    x <- 0.5 - total / 2
    for (i in seq_along(guides)) {
      i.guide_draw(guides[[i]], x, 0.5, 0, 0.5, horiz = TRUE, plot = TRUE)
      x <- x + ws[i] + gap
    }
  } else {
    hs <- vapply(rects, function(r) r$h, numeric(1))
    total <- sum(hs) + gap * max(0, length(guides) - 1)
    y <- 0.5 + total / 2
    for (i in seq_along(guides)) {
      i.guide_draw(guides[[i]], 0.5, y, 0.5, 1, horiz = FALSE, plot = TRUE)
      y <- y - hs[i] - gap
    }
  }
  invisible(NULL)
}

# Draw (or, with plot = FALSE, just measure) one guide at the given anchor and
# justification. Returns list(left, top, w, h) in the current user coordinates.
# Everything is drawn through the renderer, so guides also appear in as_svg().
i.guide_draw <- function(g, x, y, xjust, yjust, horiz, plot) {
  if (g$type == "continuous") {
    return(i.colorbar(g, x, y, xjust, yjust, horiz, plot))
  }
  cex <- 0.8
  labs <- g$labels
  n <- length(labs)
  # user units per inch, for keys sized in inches
  usr <- graphics::par("usr")
  pin <- graphics::par("pin")
  ux <- diff(usr[1:2]) / pin[1]
  uy <- diff(usr[3:4]) / pin[2]

  key_r <- i.guide_key_radius(g) # inches
  key_w <- if (g$aesthetic == "width") 0.3 * ux else 2 * max(key_r) * ux
  gap <- 0.08 * ux
  lab_w <- graphics::strwidth(labs, cex = cex)
  row_h <- pmax(
    1.6 * graphics::strheight("M", cex = cex),
    rep(2.3 * key_r * uy, length.out = n)
  )
  title_h <- if (is.null(g$name)) 0 else 1.6 * graphics::strheight("M")
  title_w <- if (is.null(g$name)) 0 else graphics::strwidth(g$name)

  entry_w <- key_w + gap + lab_w
  if (horiz) {
    w <- max(title_w, sum(entry_w) + 2 * gap * max(0, n - 1))
    h <- title_h + max(row_h)
  } else {
    w <- max(title_w, key_w + gap + max(lab_w))
    h <- title_h + sum(row_h)
  }
  left <- x - xjust * w
  top <- y + (1 - yjust) * h

  if (plot) {
    if (!is.null(g$name)) {
      i.guide_text(left, top - title_h / 2, g$name, cex = 1, adj = c(0, 0.5))
    }
    if (horiz) {
      kx <- left + c(0, cumsum(entry_w + 2 * gap)[-n])
      ky <- rep(top - title_h - max(row_h) / 2, n)
    } else {
      kx <- rep(left, n)
      ky <- top - title_h - cumsum(row_h) + row_h / 2
    }
    if (g$aesthetic == "width") {
      i.r_segments(kx, ky, kx + key_w, ky, col = "grey30", lwd = g$sizes)
    } else {
      bg <- if (g$aesthetic == "color") g$colors else "grey70"
      i.r_symbols(
        "circles",
        kx + key_w / 2,
        ky,
        dim = rep(key_r * ux, length.out = n),
        bg = bg,
        fg = "black",
        lwd = 1
      )
    }
    i.guide_text(kx + key_w + gap, ky, labs, cex = cex, adj = c(0, 0.5))
  }
  list(left = left, top = top, w = w, h = h)
}

# Radius, in inches, of the legend keys of a discrete guide: fixed for colours,
# proportional to the mapped sizes (within a legible range) for sizes.
i.guide_key_radius <- function(g) {
  base <- 0.06
  if (g$aesthetic != "size") {
    return(base)
  }
  sizes <- g$sizes
  if (length(sizes) == 0 || all(!is.finite(sizes))) {
    return(base)
  }
  mx <- max(sizes, na.rm = TRUE)
  if (mx <= 0) {
    return(rep(base, length(sizes)))
  }
  base * (0.45 + 1.25 * sizes / mx)
}

i.guide_text <- function(x, y, labels, cex, adj) {
  i.r_text(
    x,
    y,
    labels = labels,
    col = graphics::par("fg"),
    family = "",
    font = 1,
    cex = cex,
    srt = 0,
    adj = adj
  )
}

i.guide_rect <- function(xleft, ybottom, xright, ytop, col, border) {
  i.r_polygon(
    c(xleft, xright, xright, xleft),
    c(ybottom, ybottom, ytop, ytop),
    col = col,
    border = border
  )
}

i.colorbar <- function(g, x, y, xjust, yjust, horiz, plot) {
  labs <- format(g$limits, digits = 3)
  fill <- grDevices::rgb(
    grDevices::colorRamp(g$ramp)(seq(0, 1, length.out = 50)),
    maxColorValue = 255
  )
  cex <- 0.8
  lh <- 1.2 * graphics::strheight("M")
  title_h <- if (is.null(g$name)) 0 else 1.6 * graphics::strheight("M")

  if (horiz) {
    barw <- 0.5
    barh <- 0.12
    w <- barw
    h <- barh + lh + title_h
  } else {
    barw <- 0.12
    label_w <- max(graphics::strwidth(labs, cex = cex)) + 0.02
    barh <- 0.5
    w <- barw + label_w
    h <- barh + title_h
  }
  left <- x - xjust * w
  top <- y + (1 - yjust) * h

  if (plot) {
    bar_top <- top - title_h
    if (horiz) {
      xs <- seq(left, left + barw, length.out = 51)
      for (k in 1:50) {
        i.guide_rect(xs[k], bar_top - barh, xs[k + 1], bar_top, fill[k], NA)
      }
      i.guide_rect(left, bar_top - barh, left + barw, bar_top, NA, "grey40")
      ylab <- bar_top -
        barh -
        0.2 * lh -
        0.5 * graphics::strheight("M", cex = cex)
      i.guide_text(left, ylab, labs[1], cex = cex, adj = c(0, 0.5))
      i.guide_text(left + barw, ylab, labs[2], cex = cex, adj = c(1, 0.5))
      if (!is.null(g$name)) {
        i.guide_text(
          left + barw / 2,
          top - title_h / 2,
          g$name,
          cex = 1,
          adj = c(0.5, 0.5)
        )
      }
    } else {
      ys <- seq(bar_top - barh, bar_top, length.out = 51)
      for (k in 1:50) {
        i.guide_rect(left, ys[k], left + barw, ys[k + 1], fill[k], NA)
      }
      i.guide_rect(left, bar_top - barh, left + barw, bar_top, NA, "grey40")
      i.guide_text(
        left + barw + 0.02,
        c(bar_top - barh, bar_top),
        labs,
        cex = cex,
        adj = c(0, 0.5)
      )
      if (!is.null(g$name)) {
        i.guide_text(left, top - title_h / 2, g$name, cex = 1, adj = c(0, 0.5))
      }
    }
  }
  list(left = left, top = top, w = w, h = h)
}
