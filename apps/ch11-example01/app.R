library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Simple linear regression"), sidebarLayout(sidebarPanel(selectInput("x","Predictor",c("StudyHours","SleepHours","StressScore"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(x=wellness[[input$x]],y=wellness$GPA); fit <- lm(y~x,d); plot(d$x,d$y,xlab=input$x,ylab="GPA",pch=19,col="steelblue"); abline(fit,col="red",lwd=2); title(sprintf("Slope %.3f; R-squared %.3f",coef(fit)[2],summary(fit)$r.squared))
  })
}
shinyApp(ui, server)
