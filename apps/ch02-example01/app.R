library(shiny)
ui <- fluidPage(numericInput("sleep", "Sleep (hours per night)", 7, min = 0, max = 24))
shinyApp(ui, function(input, output, session) {})
