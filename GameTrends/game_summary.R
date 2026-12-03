#'game summary of dataset
#'
#' @param data A video game dataset.
#' @return A summary of the dataset with the game_summary class.
#' @examples
#' games <- data.frame(
#'   Genre = c("Action", "RPG", "Sports"),
#'   Platform = c("PC", "PS5", "Xbox"),
#'   Rating = c(8.5, 9.0, 7.5),
#'   Playtime = c(12, 35, 8)
#' )
#'
#' game_summary(games)
#' @export
game_summary <- function(data) {
  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  result <- summary(data)
  class(result) <- c("game_summary", class(result))

  result
}

#' Prints a game summary
#'
#' @param x A game summary object.
#' @param ... Additional arguments passed to the print method.
#' @return The game summary, printed to the console.
#' @export
print.game_summary <- function(x, ...) {
  cat("Summary of video game dataset:\n")
  NextMethod("print")
}
