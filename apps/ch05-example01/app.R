library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v", "Variable", c("SleepHours", "StudyHours", "StressScore", "GPA")), sliderInput("bins", "Bins", 5, 40, 15), plotOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlot({ggplot(wellness, aes(x=.data[[input$v]])) + geom_histogram(bins=input$bins, fill="steelblue", color="white") + theme_minimal()})
}
shinyApp(ui, server)
