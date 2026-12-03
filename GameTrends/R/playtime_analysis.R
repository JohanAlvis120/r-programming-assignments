#' calculates average playtime of video games
#'
#' @param data A video game dataset.
#' @param playtime The playtime column.
#' @return The average playtime.
#' @examples
#' games <- data.frame(
#'   Playtime = c(10, 20, 30, 40, 50)
#' )
#' playtime_analysis(games, "playtime")
#' @export
#'
playtime_analysis <- function(data, playtime) {
  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  if (!playtime %in% names(data)) {
    stop("Playtime column was not found.")
  }

  mean(data[[playtime]], na.rm = TRUE)
}
