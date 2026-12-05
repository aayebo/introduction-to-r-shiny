# Run from project root: Rscript tests/test-capstones.R
library(shiny)
e <- new.env(); sys.source("apps/capstone-math/app.R", envir=e)
testServer(e$server, {session$setInputs(n=10,method="Midpoint"); stopifnot(abs(sum(calc()$h*calc()$y)-2.66)<1e-8)})
e <- new.env(); sys.source("apps/capstone-statistics/app.R", envir=e)
testServer(e$server, {session$setInputs(n=30,mu=0,run=1); stopifnot(length(sim()$m)==1000,sim()$n==30)})
