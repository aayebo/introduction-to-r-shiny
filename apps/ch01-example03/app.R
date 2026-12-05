library(shiny)
ui <- fluidPage(textInput("name", "Your name", "Reader"), textOutput("greeting"))
server <- function(input, output, session) {
  output$greeting <- renderText(paste("Welcome,", input$name))
}
shinyApp(ui, server)
