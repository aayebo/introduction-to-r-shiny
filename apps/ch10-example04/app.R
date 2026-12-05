library(shiny)
ui <- fluidPage(titlePanel("Power planning"), sidebarLayout(sidebarPanel(sliderInput("d","Standardized difference",.1,1.5,.5,step=.1), sliderInput("n","Maximum sample size per group",10,200,100)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    n <- 2:input$n; pow <- sapply(n,function(k) power.t.test(n=k,delta=input$d,sd=1,type="two.sample",strict=TRUE)$power); plot(n,pow,type="l",ylim=c(0,1),xlab="Sample size per group",ylab="Power"); abline(h=.8,lty=2)
  })
}
shinyApp(ui, server)
