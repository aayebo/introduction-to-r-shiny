library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("One-sample t test"), sidebarLayout(sidebarPanel(numericInput("m","Null mean",7), selectInput("alt","Alternative",c("two.sided","less","greater"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    x <- wellness$SleepHours; t <- t.test(x,mu=input$m,alternative=input$alt); hist(x,col="lightblue",main=sprintf("t = %.3f; p = %.4g",t$statistic,t$p.value),xlab="Sleep hours"); abline(v=input$m,col="red")
  })
}
shinyApp(ui, server)
