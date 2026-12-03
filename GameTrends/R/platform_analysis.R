#' Analyzes the number of games on each platform
#'
#' @param data A video game dataset.
#' @param platform The platform column.
#' @return A count of games on each platform.
#' @examples
#' games <- data.frame(
#'   Platform = c("PC", "PS5", "PC", "Switch", "PS5")
#' )
#' platform_analysis(games, "Platform")
#' @export
#'
platform_analysis <- function(data, platform) {
  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  if (!platform %in% names(data)) {
    stop("Platform column was not found.")
  }

  sort(table(data[[platform]]), decreasing = TRUE)
}
