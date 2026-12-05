library(shiny)
ui <- fluidPage(numericInput("n", "Sample size", 30, min=1, max=10000), actionButton("run", "Simulate"), textOutput("result"))
server <- function(input, output, session) {
 result <- reactive({
  n <- input$n
  validate(need(is.finite(n) && n >= 1 && n <= 10000 && n == floor(n), "Enter an integer from 1 to 10000."))
  paste("Simulated mean for n =", n, ":", round(mean(rnorm(n)), 3))
 }) |> bindEvent(input$run, ignoreInit=TRUE)
 output$result <- renderText(result())
}
shinyApp(ui, server)
