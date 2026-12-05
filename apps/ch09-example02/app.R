library(shiny)
ui <- fluidPage(titlePanel("Binomial probabilities"), sidebarLayout(sidebarPanel(sliderInput("n","Trials",1,100,20), sliderInput("p","Success probability",0,1,.3,step=.01)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    k <- 0:input$n; plot(k,dbinom(k,input$n,input$p),type="h",lwd=3,xlab="Successes",ylab="Probability")
  })
}
shinyApp(ui, server)
