library(shiny)
ui <- fluidPage(titlePanel("Normal probability"),
                sliderInput("z", "Standardized cutoff", -4, 4, 1.96, .01),
                textOutput("prob"), plotOutput("curve"))
server <- function(input, output, session) {
  output$prob <- renderText(sprintf("P(Z <= z) = %.4f", pnorm(input$z)))
  output$curve <- renderPlot({
    curve(dnorm(x), -4, 4, xlab="z", ylab="Density")
    x <- seq(-4, input$z, length.out=200)
    polygon(c(-4,x,input$z), c(0,dnorm(x),0), col="skyblue", border=NA)
    curve(dnorm(x), add=TRUE)
  })
}
shinyApp(ui, server)
