library(shiny)
ui <- fluidPage(sliderInput("n", "Sample size", 5, 100, 30),
                actionButton("go", "Simulate"), plotOutput("p"))
server <- function(input, output, session) {
  means <- reactive({
    set.seed(42)
    replicate(2000, mean(rexp(input$n)))
  }) |> bindCache(input$n, cache = "session") |>
    bindEvent(input$go, ignoreNULL = FALSE)
  output$p <- renderPlot(hist(means(), col="steelblue",
                             main="Sampling means", xlab="Mean"))
}
shinyApp(ui, server)
