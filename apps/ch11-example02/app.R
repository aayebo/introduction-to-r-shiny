library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Multiple regression diagnostics"), sidebarLayout(sidebarPanel(checkboxGroupInput("x","Predictors",c("StudyHours","SleepHours","StressScore"),selected=c("StudyHours","SleepHours"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(length(input$x)>0); fit <- lm(reformulate(input$x,response="GPA"),data=wellness); plot(fitted(fit),resid(fit),pch=19,col="steelblue",xlab="Fitted GPA",ylab="Residual"); abline(h=0,lty=2)
  })
}
shinyApp(ui, server)
