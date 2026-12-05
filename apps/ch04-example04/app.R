library(shiny)
ui <- fluidPage(sliderInput("x", "Value", 0, 10, 5), actionButton("reset", "Reset"), textOutput("result"))
server <- function(input, output, session) {
 observeEvent(input$reset, updateSliderInput(session, "x", value=5))
 output$result <- renderText(input$x)
}
shinyApp(ui, server)
