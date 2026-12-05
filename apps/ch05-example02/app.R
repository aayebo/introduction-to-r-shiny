library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v", "Outcome", c("GPA", "StressScore", "SleepHours")), plotOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlot({ggplot(wellness, aes(x=Major,y=.data[[input$v]])) + geom_boxplot(outlier.shape=NA) + geom_jitter(width=.15,alpha=.25) + theme_minimal()})
}
shinyApp(ui, server)
