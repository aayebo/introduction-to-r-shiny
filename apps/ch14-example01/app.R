library(shiny)
ui <- fluidPage(numericInput("n", "Sample size", 20),
                numericInput("sd", "Standard deviation", 5),
                textOutput("se"))
server <- function(input, output, session) {
  output$se <- renderText({
    validate(need(isTRUE(is.finite(input$n) && input$n >= 2 &&
      input$n == floor(input$n)), "Enter an integer of at least 2."),
      need(isTRUE(is.finite(input$sd) && input$sd > 0),
      "Enter a positive standard deviation."))
    sprintf("Standard error: %.3f", input$sd / sqrt(input$n))
  })
}
shinyApp(ui, server)
