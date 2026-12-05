library(shiny)
ui <- fluidPage(titlePanel("Normal probability"), sidebarLayout(sidebarPanel(sliderInput("mu","Mean",-3,3,0), sliderInput("s","SD",0.5,3,1), sliderInput("q","Cutoff",-6,6,1.96,step=.01)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    x <- seq(input$mu-5*input$s,input$mu+5*input$s,length.out=500); y <- dnorm(x,input$mu,input$s); plot(x,y,type="l",xlab="Value",ylab="Density"); i <- x<=input$q; if(any(i)) polygon(c(x[i],rev(x[i])),c(y[i],rep(0,sum(i))),col="lightblue",border=NA); lines(x,y); title(sprintf("P(X <= cutoff) = %.4f",pnorm(input$q,input$mu,input$s)))
  })
}
shinyApp(ui, server)
