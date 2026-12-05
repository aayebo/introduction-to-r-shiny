# Run from project root: Rscript scripts/test-source.R
files <- list.files("apps", pattern="[.]R$", recursive=TRUE, full.names=TRUE)
for (f in files) { parse(file=f); message("Parsed: ",f) }
stopifnot(abs(pnorm(1.96)-0.9750021)<1e-6)
stopifnot(abs(2/30*sum((seq(0,2-2/30,length.out=30)+1/30)^2)-8/3)<.001)
d <- read.csv("data/student-wellness.csv"); stopifnot(all(c("GPA","SleepHours","StressScore") %in% names(d)))
s <- read.csv("data/patients.csv"); stopifnot(all(s$status %in% 0:1),all(s$time>0))
m <- read.csv("data/studies.csv"); stopifnot(all(m$vi>0))
message("Source parsing and numerical checks passed; browser tests still required.")
