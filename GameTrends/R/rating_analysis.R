#' average rating of video games
#'
#' @param data A video game dataset.
#' @param rating The rating column.
#' @return The average game rating.
#' @examples
#' games <- data.frame(
#'   Rating = c(7, 8, 9, 6, 10)
#' )
#' rating_analysis(games, "rating")
#' @export
#'
rating_analysis <- function(data, rating) {
  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  if (!rating %in% names(data)) {
    stop("Rating column was not found.")
  }

  mean(data[[rating]], na.rm = TRUE)
}
