library(shiny)
ui <- fluidPage(sliderInput("x", "Value", 0, 10, 3), textOutput("square"), textOutput("double"))
server <- function(input, output, session) {
 squared <- reactive(input$x^2)
 output$square <- renderText(squared())
 output$double <- renderText(2 * squared())
}
shinyApp(ui, server)
