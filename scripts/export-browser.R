# Run from project root after installing shinylive.
for (id in c("ch09-example01", "capstone-statistics", "capstone-math")) {
  shinylive::export(file.path("apps",id), file.path("browser-apps",id))
}
