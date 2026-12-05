library(shiny)
library(bslib)
ui <- page_sidebar(title = "Wellness questionnaire", sidebar = sidebar(numericInput("sleep", "Sleep (hours)", 7, min = 0, max = 24), sliderInput("stress", "Stress (0–10)", 0, 10, 5)), card(card_header("Your responses"), textOutput("summary")))
server <- function(input, output, session) {
  output$summary <- renderText({
    req(input$sleep)
    validate(need(input$sleep >= 0 && input$sleep <= 24, "Enter 0–24 hours."))
    paste("Sleep:", input$sleep, "hours; stress:", input$stress)
  })
}
shinyApp(ui, server)
