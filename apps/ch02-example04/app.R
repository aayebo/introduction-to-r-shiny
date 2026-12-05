library(shiny)
ui <- fluidPage(checkboxInput("details", "Show optional details"), conditionalPanel("input.details", textInput("note", "Optional non-identifying note")), tabsetPanel(tabPanel("Overview", textOutput("status")), tabPanel("Help", p("This is a demonstration only."))))
server <- function(input, output, session) { output$status <- renderText(if (isTRUE(input$details)) "Details visible" else "Details hidden") }
shinyApp(ui, server)
