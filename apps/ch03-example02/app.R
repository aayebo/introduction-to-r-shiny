library(shiny)
ui <- fluidPage(verbatimTextOutput("stats"), tableOutput("rows"), plotOutput("plot"))
server <- function(input, output, session) {
 output$stats <- renderPrint(summary(mtcars$mpg))
 output$rows <- renderTable(head(mtcars[, c("mpg", "wt")]))
 output$plot <- renderPlot(plot(mtcars$wt, mtcars$mpg, xlab = "Weight (1000 lb)", ylab = "Miles per gallon"))
}
shinyApp(ui, server)
