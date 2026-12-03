#' counts number of games in each genre
#' #'
#' @param data A video game dataset.
#' @param genre The genre column.
#' @return A count of games in each genre.
#' @examples
#' games <- data.frame(
#'   Genre = c("Action", "RPG", "Action", "Sports", "RPG")
#' )
#' genre_analysis(games, "Genre")
#' @export
#'
genre_analysis <- function(data, genre) {
  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  if (!genre %in% names(data)) {
    stop("Genre column was not found.")
  }

  sort(table(data[[genre]]), decreasing = TRUE)
}
