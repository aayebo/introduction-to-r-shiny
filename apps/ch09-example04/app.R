library(shiny)
ui <- fluidPage(titlePanel("Monte Carlo estimation"), sidebarLayout(sidebarPanel(sliderInput("n","Simulations",100,10000,1000,step=100), actionButton("go","Resample")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  sims <- eventReactive(input$go, rnorm(input$n)<=1, ignoreNULL=FALSE)
  output$p <- renderPlot({
    z <- sims(); plot(seq_along(z),cumsum(z)/seq_along(z),type="l",ylim=c(0,1),xlab="Replications",ylab="Estimated probability"); abline(h=pnorm(1),col="red")
  })
}
shinyApp(ui, server)
