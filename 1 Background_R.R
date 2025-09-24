rm(list=ls()) # Remove all objects

#///////////////////////////////////////////////////////////////////////////
# Notes --------------------------------------------------------------------
#///////////////////////////////////////////////////////////////////////////

"
Core fundamentals of programming (language-independent)
  - Variables & data types: numbers, strings, arrays/matrices, lists, dictionaries
  - Functions: writing reusable code, modular design, passing arguments, returning results
  - Control flow: if, for, while, logical branching
  - Vectorization & loops: efficiently manipulating collections of data
  - Debugging & testing: systematic error fixing
  - Algorithmic thinking: break problems into smaller steps
  - Data structures: arrays, matrices, lists, sets, dictionaries, etc.

Language differences:
  R: functions are central; functional programming & data pipelines
  Python: functions + objects; general-purpose, OOP for large systems
  GAUSS/MATLAB: functions + vectorization; optimized for matrices

Takeaway:
  - Learning programming fundamentals is more important than any language
  - Once fundamentals are understood, switching languages is easy
  - Today: focus on R, transferable to Python
"

#///////////////////////////////////////////////////////////////////////////
# Basic Arithmetic ---------------------------------------------------------
#///////////////////////////////////////////////////////////////////////////

o1 <- 1 + 2; o1
o2 <- 1 - 2; o2
o3 <- 1 * 2; o3
o4 <- 1 / 2; o4
o5 <- o1 + o2; o5

#///////////////////////////////////////////////////////////////////////////
# Data Structures ----------------------------------------------------------
#///////////////////////////////////////////////////////////////////////////

# Vectors
x1 <- rep(4, 5000000)
h <- rep(NA, 10); h
a <- rep("a", 10); a
class(x1)
class(a)
class(h)

x <- seq(-5, 50, by = 5); x
y <- seq(along = x); y
z1 <- 1:5000000
class(z1)
length(x1); object.size(x1)
length(z1); object.size(z1)

e <- rnorm(100, mean = 2, sd = 1); e
class(e)

# Data frames
DF1 <- data.frame(v = 1:4, ch = c("a", "B", "c", "d"), n = 1); DF1
class(DF1)

# Lists
list1 <- list(a = c(1,2), b = "hi", c = TRUE, d = 1:20); list1
class(list1)

# Matrices
z <- 1:10
mat <- matrix(z, ncol = 2); mat
mat[3,1]
matt <- t(mat); matt
mats <- matt %*% mat; mats  # matrix multiplication
mat * mat                   # elementwise multiplication
solve(mats)                 # inverse
det(mats)                   # determinant
mate <- eigen(mats); mate   # eigenvalues/eigenvectors

# Arrays
mat1 <- matrix(z, ncol = 1); mat1
mat1[3]
ar <- array(x, dim = c(2,2,3)); ar
ar[2,1,2]

# Row/column bind
rbind(y,y)
cbind(y,y)

#///////////////////////////////////////////////////////////////////////////
# Comparison and Logic Operators -------------------------------------------
#///////////////////////////////////////////////////////////////////////////

x <- 1:6
y <- c(TRUE, FALSE, 0, 6)
z <- c(FALSE, TRUE, FALSE, TRUE)

# AND
(x > 2) & (x < 5)
(x[1] > 2) & (x[1] < 5)

# OR / XOR
(x < 2) | (x > 5)
(x[1] < 2) | (x[1] > 5)
xor(c(TRUE,FALSE),c(FALSE,TRUE))

# NOT
!y
!z


#///////////////////////////////////////////////////////////////////////////
# User Defined Functions ---------------------------------------------------
#///////////////////////////////////////////////////////////////////////////

# One-input function
y1inputb <- function(input){-input^a + input^b + input^c}

a <- 2; b <- 3; c <- 4; # define parameters globally
y1inputb(2)

a <- 5; b <- 2; c <- 7; # redefine the global parameters
y1inputb(2)

y1inputb(4)
log(10)


# Multi-input function (separate arguments)
y3inputa <- function(arg1,arg2,arg3){
  #equations for function
  P1 <- a*arg1
  P2 <- b*arg2
  P3 <- c*arg3
  P <- P1 + P2 + P3
  return(P)
}

a <- 2; b <- 3; c <- 4; # define global parameters
y3inputa(1,1,1)
y3inputa(1,2,1)
y3inputa(1,2,3)


# Multi-input function (vector input)
y3inputb <- function(arg){ 
  x1 <- arg[1]
  x2 <- arg[2]
  x3 <- arg[3]
  #equations for function
  P <- a*x1 + b*x2 + c*x3
  return(P)
}

a <- 2; b <- 3; c <- 4; # define global parameters
vec1 <- c(1,1,1)
y3inputb(vec1)
y3inputb(c(1,2,1))
y3inputb(c(1,2,3))

# Multi-input function with default parameters
y3ainput <- function(arg,a=2,b=4,c=9){ 
  x1 <- arg[1]
  x2 <- arg[2]
  x3 <- arg[3]
  #equations for function
  P <- a*x1 + b*x2 + c*x3
  return(P)
}

y3ainput(arg = c(2,3,5))
y3ainput(arg = c(2,3,5),a=7,b=3,c=4)
y3ainput(c(1,2,1),2,3,4)
y3ainput(c(1,2,3),2,3,4)

# Multi-input function with parameters vector
y3binput <- function(arg,parms){ 
  # arguments to the function
  x1 <- arg[1]
  x2 <- arg[2]
  x3 <- arg[3]
  
  # parameters to the function
  a <- parms[1]
  b <- parms[2]
  c <- parms[3]
  
  # equations for function
  P <- a*x1 + b*x2 + c*x3
  return(P)
}
inp <- c(2,3,5)
par <- c(2,3,4)
y3binput(inp,par)
y3binput(c(2,3,5),c(7,5,9))
y3binput(c(1,2,1),c(2,3,4))
y3binput(c(1,2,3),c(2,3,4))

# Multiple-task function (return vector)
y4inputa <- function(x1,x2){ 
  
  #equations for function
  y1 <- a*x1 + x2
  y2 <- x1 + a*x2
  y3 <- x1/x2
  
  y <- c(y1,y2,y3)
  return(y)
}

a <- 2 # define global parameter
y4inputa(2,3)
a <- 5 # redefine global parameter
y4inputa(2,4)
y4inputa(2,1)

# Multiple-task function (return list)
y4input <- function(x1,x2){ 
  
  #equations for function
  y1r <- a*x1 + x2
  y2r <- x1 + a*x2
  y3r <- x1/x2
  
  return(list(y1 = y1r,y2 = y2r,y3 = y3r))
}

a <- 2; # define global parameters
ysoln <- y4input(1,1)
ysoln <- y4input(1,1)
ysoln$y1; ysoln$y2; ysoln$y3

v1 <- 1:6; v2 <- seq(2,12,2)
y4input(v1,v2)


# Default arguments
y4ainput <- function(x1 = 3, x2 = 2, a = 2){ 
  
  #equations for function
  y1r <- a*x1 + x2
  y2r <- x1 + a*x2
  y3r <- x1/x2
  
  list(y1r,y2r,y3r)
}


y4ainput()   # using default values for both argument

y4ainput(,1) # using default value for the firts argument
y4ainput(x2=1) # using default value for the firts argument
y4ainput(1,) # using default value for the second argument
y4ainput(x1=1) # using default value for the second argument
y4ainput(x1=5, x2=6, a=4) # no default values

#///////////////////////////////////////////////////////////////////////////
# For Loops and Vectorization ---------------------------------------------
#///////////////////////////////////////////////////////////////////////////

# Simple for loop: printing index values
n <- 4
for(i in 1:n){
  print(i)
}

# Using index in calculations
x <- 0
for(i in 15:36){
  x <- x + 1
  y <- i*2 + i^3
  print(c(x, i, y))
}

# Looping over non-numeric elements
CV <- c("a", "b", "c", "d")
for(i in CV){
  print("loop")
  print(i)
}

# Storing values from a loop
n <- 10
hold <- rep(NA, n) # placeholder
for(i in seq(n)){
  hold[i] <- i + i^2
}
hold

# Simulating normal data
N.Sim <- 500
dataN <- rep(NA, N.Sim)
for(i in seq(N.Sim)){
  dataN[i] <- rnorm(1, mean = 0, sd = 1)
}
hist(dataN)
mean(dataN); sd(dataN)

# Vectorized alternative: much faster and simpler
dataN2 <- rnorm(N.Sim, mean = 0, sd = 1)
hist(dataN2)
mean(dataN2); sd(dataN2)

# Multiple indexes example: nested loops
n <- 5
holdl <- rep(NA, n*n)
k <- 0
for(i in seq(n)){
  for(j in seq(n)){
    k <- k + 1
    holdl[k] <- i + j^2
    print(c(i, j, k, holdl[k]))
  }
}

# Vectorized alternative using expand.grid
a <- 1:n; b <- 1:n
comb <- expand.grid(a, b)
holdc <- comb[[1]] + comb[[2]]^2
all(sort(holdc) == sort(holdl)) # check equality

# Design matrices: all combinations of factors
Letter <- c("A", "B")
Number <- 1:4
Expression <- c("hat","dog")
Dmtx1 <- expand.grid(Letter, Number)
Dmtx2 <- expand.grid(Letter, Number, Expression)
Dmtx1; Dmtx2

# If statements inside loops
x <- seq(1, 10, 0.5)
hold <- vector('integer', length(x))
for(i in seq(x)){
  if(x[i] < 5){
    hold[i] <- x[i] - 10
  } else {
    hold[i] <- x[i] / x[i]
  }
}
hold

# Handling unknown length vectors
x <- seq(1, 4.5, 0.5)
hold1 <- vector('integer', length(x))
hold2 <- rep(NA, length(x))
hold3 <- NULL

for(i in seq(x)){
  if(x[i] < 5){
    hold1[i] <- x[i] - 10
    hold2[i] <- x[i] - 10
    hold3[i] <- x[i] - 10
  } else {
    stop("Values need to be < 5")
  }
}
hold1; hold2; hold3

# Filtering positive values from a large vector
n <- 5000000
x <- rnorm(n, mean = 0, sd = 2)
y <- 1 + x / 4

# For loop approach without preallocation
k <- 0
PosVec1 <- NULL
system.time({
  for(i in seq(n)){
    if(x[i] > 0){
      k <- k + 1
      PosVec1[k] <- x[i]
    }
  }
})

# Pre-allocated version (faster)
k <- 0
PosVec2 <- rep(NA, length(x))
system.time({
  for(i in seq(n)){
    if(x[i] > 0){
      k <- k + 1
      PosVec2[k] <- x[i]
    }
  }
  PosVec2 <- na.omit(PosVec2)
})

# Vectorized version (fastest)
PosVec3 <- x[x > 0]

# Verify all methods produce the same result
summary(PosVec1 - PosVec2)
summary(PosVec1 - PosVec3)

# Keeping y values for x between 0 and 1
k <- 0
KZO <- c()
for(i in seq(n)){
  if(x[i] > 0 & x[i] < 1){
    k <- k + 1
    KZO[k] <- y[i]
  }
}
KZO

#///////////////////////////////////////////////////////////////////////////
# Optimization, root-finding, and utility maximization ---------------------------------------------------
#///////////////////////////////////////////////////////////////////////////


"
Computers are very powerful, but very literal/mechanical!

They execute instructions exactly as written.

If your instructions are unclear or wrong, R will either:
  - give an error, or
  - produce incorrect results silently.

Functions in R can be thought of as self-contained instructions  that the computer
  follows to solve a specific problem or compute a result.
"



#///////////////////////////////////////////////////////////////////////////////
# Function for optimization
fopt <- function(xf,parms){
  a1f <- parms[1]
  a2f <- parms[2]
  a3f <- parms[3]
  
  fcnf <- -xf**a1f + a2f*xf + a3f
  return(fcnf)
}

X <- seq(-10,10,0.2) # Parameters
Y <- fopt(X,parms = c(2,3,6))
plot(X,Y)

solfopt <- optimize(f=fopt, interval=c(-1,10), maximum = TRUE,parms = c(2,3,6))
xmax <- solfopt$maximum
fval <- solfopt$objective
c(xmax,fval)



#///////////////////////////////////////////////////////////////////////////////
# Root-finding (FOC)
foc <- function(xf,parms){
  a1f <- parms[1]
  a2f <- parms[2]
  retf <- -a1f*xf^(a1f - 1) + a2f
  return(retf)
}

Y2 <- foc(X,parms=c(2,3))
plot(X,Y2)
abline(h=0)

library("rootSolve")  #load "rootSolve" package
solfoc <- multiroot(f=foc,start=0.1,parms=c(2,3))
xmax2 <- solfoc$root
fval2 <- fopt(xmax2,parms=c(2,3,6))
fval2

data.frame(Max=c(xmax,fval),
           Root=c(xmax2,fval2))


#///////////////////////////////////////////////////////////////////////////////
# Utility Maximization

### Constrained maximization
#objective function, Utility
fcnU <- function(inputs,parms){
  xf <- inputs[1]
  yf <- inputs[2]
  
  af <- parms[1]
  
  retf <- xf*yf + af*xf
  return(-retf) # "-" because 'auglag' is a minimization algorithm
}

#constraint function, Budget constraint
fcnBC <- function(inputs,parms){
  # the constraint must be in from of "fcnBC == 0"
  xf <- inputs[1]
  yf <- inputs[2]
  
  pxf <- parms[2]
  pyf <- parms[3]
  Mf <- parms[4]

  constf <- pxf*xf + pyf*yf - Mf
  return(constf)
}

#constraint function, non-negativity
fcnNonNeg <- function(inputs,parms){
  # The constraint must be in from of "fcnNonNeg >= 0"
  # This implies that "inputs >= 0"
  hf <- inputs
  return(hf)
}


library("alabama") # load "alabama" optimization package

stval <- c(1,1)
solU <- auglag(par = stval,  fn = fcnU, heq = fcnBC, hin = fcnNonNeg,parms=c(3,5,3,25));solU
solinput <- solU$par;solinput
xstar <- solinput[1]
ystar <- solinput[2]
optU <- -1*solU$value;optU

### Mixed Complementarity Problem
#system of equations to solve
fcnUFOC <- function(inputs,parms){
  # 3 variables to solve
  xf <- inputs[1]
  yf <- inputs[2]
  lamf <- inputs[3]
  
  af <- parms[1]
  pxf <- parms[2]
  pyf <- parms[3]
  Mf <- parms[4]
  
  # 3 equations to solve
  FOCxf   <- yf + af - pxf*lamf
  FOCyf  <- xf - pyf*lamf
  FOClamf <- Mf - pxf*xf - pyf*yf
  return(c(FOCxf,FOCyf,FOClamf))
}

stval <- c(1,1,1)
fcnUFOC(stval,parms = c(3,5,3,25))

solUFOC <- multiroot(f=fcnUFOC, start=stval,parms = c(3,5,3,25));solUFOC
solinput2 <- solUFOC$root;solinput2
xstar2 <- solinput2[1]
ystar2 <- solinput2[2]
optU2 <- -1*fcnU(solinput2[-3],parms = c(3,5,3,25));optU2

data.frame(Umax=c(xstar,ystar),Root=c(xstar2,ystar2))


# Supply and Demand -------------------------------------------------------
fcnSD <- function(vec,parms){
  # 2 variables to solve
  pf <- vec[1]
  xf <- vec[2]
  
  af <- parms[1]
  bf <- parms[2]
  cf <- parms[3]
  df <- parms[4]
  
  # 2 equations to solve (equilibrium embedded)
  eq1 <- af + bf*xf - pf   # supply equation
  eq2 <- xf - (cf - df*pf) # demand equation
  
  return(c(eq1,eq2))
}

fcnSD2 <- function(vec,parms){
  # 2 variables to solve
  pf <- vec[1]
  xsf <- vec[2]
  xdf <- vec[3]
  
  af <- parms[1]
  bf <- parms[2]
  cf <- parms[3]
  df <- parms[4]
  
  # 2 equations to solve
  eq1f <- af + bf*xsf - pf     # supply equation
  eq2f <- xdf - (cf - df*pf)  # demand equation
  eq3f <- xsf - xdf         # equilibrium
  
  return(c(eq1f,eq2f,eq3f))
}

### Case 1
stval <- c(2,2,6)
solSD <- multiroot(fcnSD2, stval, parms = c(af=1.5,bf=0.89,cf=10,df=2))
solpq <- solSD$root
pstar <- solpq[1];pstar
qsstar <- solpq[2];qsstar
qdstar <- solpq[3];qdstar

### Case 2
stval <- c(1,1)
solSD2 <- multiroot(fcnSD, stval, parms = c(af=1.5,bf=0.89,cf=10,df=2))
solpq2 <- solSD2$root
pstar2 <- solpq2[1];pstar2
qstar2 <- solpq2[2];qstar2

### Case 3
# Parameters
stval <- c(1,1)
solSD3 <- multiroot(fcnSD, stval, parms = c(af=-10,bf=0.89,cf=10,df=2))
solpq3 <- solSD3$root
pstar3 <- solpq3[1];pstar3 # cant have negative prices, corner solution
qstar3 <- solpq3[2];qstar3

### Case 4
# Parameters
stval <- c(1,1)
solSD3 <- multiroot(fcnSD, stval,  parms = c(af=9,bf=0.89,cf=10,df=2))
solpq3 <- solSD3$root
pstar3 <- solpq3[1];pstar3
qstar3 <- solpq3[2];qstar3 # cant have negative quantity, corner solution
