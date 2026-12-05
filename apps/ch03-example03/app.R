library(shiny)
ui <- fluidPage(textInput("numbers", "Comma-separated numbers", "2,4,6"), textOutput("mean"))
server <- function(input, output, session) {
 output$mean <- renderText({
  x <- suppressWarnings(as.numeric(trimws(strsplit(input$numbers, ",", fixed = TRUE)[[1]])))
  validate(need(length(x) > 0 && all(is.finite(x)), "Enter valid finite numbers."))
  paste("Mean:", mean(x))
 })
}
shinyApp(ui, server)
