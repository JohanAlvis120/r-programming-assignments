
# Make the matrices
A <- matrix(1:100, nrow = 10)
B <- matrix(1:1000, nrow = 10)

# Check the size of each matrix
dim(A)
dim(B)

# Find the inverse and determinant of A
invA <- tryCatch(solve(A), error = function(e) e)
detA <- tryCatch(det(A), error = function(e) e)

# Try the same thing with B
invB <- tryCatch(solve(B), error = function(e) e)
detB <- tryCatch(det(B), error = function(e) e)

# Show the results
invA
detA
invB
detB

