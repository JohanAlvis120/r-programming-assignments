
# Assignment 7

# Load the mtcars dataset
data("mtcars")

# Take a look at the first six rows
head(mtcars)

# Check what the dataset looks like
str(mtcars)

# Try out some generic functions

# Print the dataset
print(mtcars)

# Get a summary of the data
summary(mtcars)

# Make a plot comparing car weight and mpg
plot(mtcars$wt, mtcars$mpg,
     main = "Car Weight vs. Miles Per Gallon",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles Per Gallon",
     pch = 19)

# Check the class and type of the dataset
class(mtcars)
typeof(mtcars)

# Make an S3 student object
s3_obj <- list(name = "Myself", age = 29, GPA = 3.5)
class(s3_obj) <- "student_s3"

# Make a print method for the student object
print.student_s3 <- function(x, ...) {
  cat("Student Information\n")
  cat("Name:", x$name, "\n")
  cat("Age:", x$age, "\n")
  cat("GPA:", x$GPA, "\n")
}

# Print the S3 object
print(s3_obj)

# Check the S3 object's class and type
class(s3_obj)
typeof(s3_obj)
isS4(s3_obj)

# Set up an S4 student class
setClass("student_s4",
         slots = c(
           name = "character",
           age = "numeric",
           GPA = "numeric"
         ))

# Create an object using the S4 class
s4_obj <- new("student_s4",
              name = "Myself",
              age = 29,
              GPA = 3.5)

# Set up a method to show the student information
setMethod("show", "student_s4",
          function(object) {
            cat("Student Information\n")
            cat("Name:", object@name, "\n")
            cat("Age:", object@age, "\n")
            cat("GPA:", object@GPA, "\n")
          })

# Show the S4 object
show(s4_obj)

# Check the S4 object's class and type
class(s4_obj)
typeof(s4_obj)
isS4(s4_obj)
slotNames(s4_obj)

# See what summary() does with the S3 object
summary(s3_obj)

# There is no custom summary method for this class,
# so R uses its default summary method
