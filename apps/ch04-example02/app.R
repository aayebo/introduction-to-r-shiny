library(shiny)
ui <- fluidPage(actionButton("add", "Add one"), actionButton("reset", "Reset"), textOutput("count"))
server <- function(input, output, session) {
 count <- reactiveVal(0L)
 observeEvent(input$add, count(count() + 1L))
 observeEvent(input$reset, count(0L))
 output$count <- renderText(count())
}
shinyApp(ui, server)
