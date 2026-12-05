library(shiny)
ui <- fluidPage(
  sliderInput("stress", "Stress rating (0–10)", 0, 10, 5),
  selectInput("transport", "Primary transport", c("Walk", "Bus", "Car")),
  checkboxGroupInput("activities", "Activities", c("Reading", "Exercise", "Music")),
  verbatimTextOutput("values")
)
server <- function(input, output, session) {
  output$values <- renderPrint(list(stress = input$stress, transport = input$transport, activities = input$activities))
}
shinyApp(ui, server)
