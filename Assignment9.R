
# Assignment 9


data("iris")
head(iris)



library(lattice)
library(ggplot2)



# Scatter plot
plot(iris$Sepal.Length, iris$Petal.Length,
     main = "Base R: Sepal Length vs. Petal Length",
     xlab = "Sepal Length",
     ylab = "Petal Length",
     col = iris$Species,
     pch = 19)

legend("topleft",
       legend = levels(iris$Species),
       col = 1:3,
       pch = 19)

# Histogram
hist(iris$Petal.Length,
     main = "Base R: Petal Length Distribution",
     xlab = "Petal Length",
     col = "lightblue",
     border = "white")


# 2. Lattice Graphics


# Scatter plot separated by species
xyplot(Petal.Length ~ Sepal.Length | Species,
       data = iris,
       main = "Lattice: Measurements by Species",
       xlab = "Sepal Length",
       ylab = "Petal Length",
       pch = 19,
       col = "darkblue")

# Box plot comparing petal length
bwplot(Petal.Length ~ Species,
       data = iris,
       main = "Lattice: Petal Length by Species",
       xlab = "Species",
       ylab = "Petal Length",
       col = "lightblue")


# 3. ggplot2


# Scatter plot with trend lines
ggplot(iris, aes(x = Sepal.Length,
                 y = Petal.Length,
                 color = Species)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "ggplot2: Sepal Length vs. Petal Length",
       x = "Sepal Length",
       y = "Petal Length",
       color = "Species") +
  theme_minimal()

# Histogram separated by species
ggplot(iris, aes(x = Petal.Length)) +
  geom_histogram(binwidth = 0.5,
                 fill = "skyblue",
                 color = "black") +
  facet_wrap(~ Species) +
  labs(title = "ggplot2: Petal Length Distribution by Species",
       x = "Petal Length",
       y = "Count") +
  theme_minimal()

