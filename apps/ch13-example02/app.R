library(shiny)
filterUI <- function(id) {
  ns <- NS(id)
  sliderInput(ns("range"), "Petal length", 1, 7, c(1,7))
}
filterServer <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    reactive({
      d <- data()
      d[d$Petal.Length >= input$range[1] &
        d$Petal.Length <= input$range[2], , drop = FALSE]
    })
  })
}
ui <- fluidPage(filterUI("filter"), tableOutput("summary"))
server <- function(input, output, session) {
  selected <- filterServer("filter", reactive(iris))
  output$summary <- renderTable({
    d <- selected()
    validate(need(nrow(d)>0, "No matching rows"))
    aggregate(Sepal.Length ~ Species, d, mean)
  })
}
shinyApp(ui, server)
