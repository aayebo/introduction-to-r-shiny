library(shiny)
ui <- fluidPage(titlePanel("Sampling distribution"), sidebarLayout(sidebarPanel(sliderInput("n","Sample size",1,100,30), selectInput("pop","Population",c("Exponential","Uniform","Normal")), actionButton("go","Simulate")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  sims <- eventReactive(input$go, { n <- input$n; replicate(1000, mean(switch(input$pop, Exponential=rexp(n), Uniform=runif(n,0,2), Normal=rnorm(n,1,1)))) }, ignoreNULL=FALSE)
  output$p <- renderPlot({
    m <- sims(); hist(m,breaks=25,col="lightblue",main="1000 sample means",xlab="Sample mean"); abline(v=1,col="red",lwd=2)
  })
}
shinyApp(ui, server)
