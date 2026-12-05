library(shiny)
ui <- fluidPage(titlePanel("Waiting times"), sliderInput("bins", "Requested bins", 5, 50, 20), plotOutput("histogram"))
server <- function(input, output, session) {
  output$histogram <- renderPlot({
    hist(faithful$waiting, breaks = input$bins, col = "steelblue", border = "white", main = "Waiting times", xlab = "Minutes")
  })
}
shinyApp(ui, server)
