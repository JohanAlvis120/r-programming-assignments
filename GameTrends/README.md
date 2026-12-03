
# GameTrends

<!-- badges: start -->
<!-- badges: end -->

GameTrends is an R package I created to explore different trends in video games. I wanted to make a package that could be used to look at different parts
of the video game industry, such as game genres, platforms, playtime, and ratings. The package includes five functions that can be used to summarize and analyze video game datasets.

## Installation

You can install the development version of GameTrends like so:
```r
install.packages("devtools")
devtools::install_github(
  "JohanAlvis120/r-programming-assignments",
  subdir = "GameTrends"
)
```
## Functions

game_summary(): Creates a summary of a video game dataset. This function also uses a custom S3 class and print method.

genre_analysis(): Counts how many games belong to each genre.

platform_analysis(): Counts how many games are available on each platform.

playtime_analysis(): Calculates the average playtime of games.

rating_analysis(): Calculates the average rating of games.


## Example


Here is a basic example of how the functions can be used with a video game dataset.
```r
library(GameTrends)

games <- data.frame(
  Genre = c("Action", "RPG", "Action", "Sports", "RPG"),
  Platform = c("PC", "PS5", "PC", "Switch", "PS5"),
  Playtime = c(10, 20, 30, 40, 50),
  Rating = c(7, 8, 9, 6, 10)
)

# Summarize the dataset
game_summary(games)

# Count games by genre
genre_analysis(games, "Genre")

# Count games by platform
platform_analysis(games, "Platform")

# Calculate average playtime
playtime_analysis(games, "Playtime")

# Calculate average rating
rating_analysis(games, "Rating")
```
## Dataset

The functions in GameTrends are designed to work with video game datasets provided by the user. The dataset should contain columns that match the type 
of analysis being performed, such as genre, platform, playtime, or rating.

## License 

Gametrends is released under ther CC0 license
