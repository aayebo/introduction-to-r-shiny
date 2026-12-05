library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
library(plotly)
ui <- fluidPage(selectInput("x", "Predictor", c("StudyHours", "SleepHours", "StressScore")), plotlyOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlotly({ggplotly(ggplot(wellness,aes(x=.data[[input$x]],y=GPA,color=Major))+geom_point()+theme_minimal())})
}
shinyApp(ui, server)
