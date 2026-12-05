library(shiny)
wellness <- read.csv("student-wellness.csv")
library(dplyr)
ui <- fluidPage(selectInput("v","Measure",c("GPA","SleepHours","StressScore")),tableOutput("s"))
server <- function(input,output,session){
 output$s <- renderTable(wellness |> group_by(Major) |> summarise(n=n(),average=mean(.data[[input$v]]),spread=sd(.data[[input$v]]),.groups="drop"))
}
shinyApp(ui,server)
