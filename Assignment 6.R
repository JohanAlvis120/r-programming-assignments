#  1

A <- matrix(c(2, 0, 1, 3), ncol = 2)
B <- matrix(c(5, 2, 4, -1), ncol = 2)

A + B
A - B


# 2

D <- diag(c(4, 1, 2, 3))

D


# 3

M <- diag(5) * 3
M[, 1] <- c(3, 2, 2, 2, 2)
M[1, 2:5] <- 1

M
