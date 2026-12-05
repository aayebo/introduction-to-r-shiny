library(shiny)
summaryUI <- function(id) {
  ns <- NS(id)
  tagList(sliderInput(ns("n"), "Sample size", 5, 100, 30),
          verbatimTextOutput(ns("stats")))
}
summaryServer <- function(id, values) {
  moduleServer(id, function(input, output, session) {
    selected <- reactive(head(values, input$n))
    output$stats <- renderPrint(summary(selected()))
    selected
  })
}
ui <- fluidPage(titlePanel("Reusable summaries"),
                fluidRow(column(6, summaryUI("a")),
                         column(6, summaryUI("b"))))
server <- function(input, output, session) {
  summaryServer("a", seq_len(100))
  summaryServer("b", sqrt(seq_len(100)))
}
shinyApp(ui, server)
