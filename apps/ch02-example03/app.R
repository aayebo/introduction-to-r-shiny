library(shiny)
ui <- fluidPage(titlePanel("Wellness explorer"), sidebarLayout(sidebarPanel(sliderInput("sleep", "Sleep (hours)", 0, 12, 7)), mainPanel(textOutput("summary"))))
server <- function(input, output, session) {
  output$summary <- renderText(paste("Reported sleep:", input$sleep, "hours"))
}
shinyApp(ui, server)
