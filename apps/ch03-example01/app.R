library(shiny)
ui <- fluidPage(textInput("label", "Label"), textOutput("result"))
server <- function(input, output, session) { output$result <- renderText(input$label) }
shinyApp(ui, server)
