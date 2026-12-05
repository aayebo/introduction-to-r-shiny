library(shiny)
wellness <- read.csv("student-wellness.csv")
library(quarto)
ui <- fluidPage(selectInput("major","Major",c("All",unique(wellness$Major))),downloadButton("report","Download HTML report"))
server <- function(input,output,session){
 output$report <- downloadHandler(filename=function() "wellness-report.html",contentType="text/html",content=function(file){
  d <- if(input$major=="All") wellness else subset(wellness,Major==input$major)
  folder <- tempfile("report-"); dir.create(folder); on.exit(unlink(folder,recursive=TRUE),add=TRUE)
  stopifnot(file.copy("report.qmd",folder)); csv <- file.path(folder,"subset.csv"); write.csv(d,csv,row.names=FALSE)
  quarto_render(file.path(folder,"report.qmd"),output_file="report.html",execute_params=list(data_file=csv),quiet=TRUE)
  stopifnot(file.copy(file.path(folder,"report.html"),file,overwrite=TRUE))
 })
}
shinyApp(ui,server)
