#'game summary of dataset
#'
#' @param data A video game dataset.
#' @return A summary of the dataset with the game_summary class.
#' @examples
#' game_summary(mtcars)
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
