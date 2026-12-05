library(shiny)

ui <- fluidPage(titlePanel("Sampling and inference laboratory"), sliderInput("n","Sample size",2,100,30), sliderInput("mu","Population mean",-3,3,0), actionButton("run","Simulate"), plotOutput("plot"), verbatimTextOutput("summary"))
server <- function(input, output, session) {
sim <- reactive({input$run; n <- input$n; mu <- input$mu; x <- matrix(rnorm(1000*n,mu,1),nrow=n); list(m=colMeans(x),mu=mu,n=n)})
output$plot <- renderPlot({z <- sim(); hist(z$m,breaks=25,main="Sampling distribution",xlab="Mean"); abline(v=z$mu,col="red",lwd=2)})
output$summary <- renderPrint({z <- sim(); h <- qnorm(.975)/sqrt(z$n); c(empirical_SE=sd(z$m), theoretical_SE=1/sqrt(z$n), coverage=mean(abs(z$m-z$mu)<=h))})
}
shinyApp(ui, server)
