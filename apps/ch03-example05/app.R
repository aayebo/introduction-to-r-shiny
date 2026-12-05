library(shiny)
ui <- fluidPage(textInput("numbers", "Comma-separated observations", "2,4,6,8"), tableOutput("stats"), plotOutput("hist"))
server <- function(input, output, session) {
 parse <- function() {
  x <- suppressWarnings(as.numeric(trimws(strsplit(input$numbers, ",", fixed = TRUE)[[1]])))
  validate(need(length(x) >= 2 && all(is.finite(x)), "Enter at least two finite numbers."))
  x
 }
 output$stats <- renderTable({x <- parse(); data.frame(n=length(x), mean=mean(x), median=median(x), sd=sd(x))})
 output$hist <- renderPlot(hist(parse(), main="Observations", xlab="Value"))
}
shinyApp(ui, server)
