library(shiny)
ui <- fluidPage(sliderInput("mu", "Mean", -3, 3, 0), sliderInput("sigma", "SD", .5, 3, 1), sliderInput("cut", "Cutoff", -6, 6, 1.96, step=.01), textOutput("prob"), plotOutput("curve"))
server <- function(input, output, session) {
 pars <- reactive({
  validate(need(is.finite(input$sigma) && input$sigma > 0, "SD must be positive."))
  list(mu=input$mu, sigma=input$sigma, cut=input$cut)
 })
 output$prob <- renderText({p <- pars(); sprintf("P(X <= %.2f) = %.4f", p$cut, pnorm(p$cut,p$mu,p$sigma))})
 output$curve <- renderPlot({
  p <- pars(); lo <- min(p$mu-4*p$sigma,p$cut); hi <- max(p$mu+4*p$sigma,p$cut)
  x <- seq(lo,hi,length.out=600); z <- seq(lo,p$cut,length.out=300)
  plot(x,dnorm(x,p$mu,p$sigma),type="n",xlab="x",ylab="Density",main="Normal distribution")
  polygon(c(lo,z,p$cut),c(0,dnorm(z,p$mu,p$sigma),0),col="lightblue",border=NA)
  lines(x,dnorm(x,p$mu,p$sigma),lwd=2); abline(v=p$cut,lty=2)
 })
}
shinyApp(ui, server)
