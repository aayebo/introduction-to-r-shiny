library(shiny)

ui <- fluidPage(titlePanel("Integration laboratory"), sliderInput("n","Rectangles",1,100,10), selectInput("method","Rule",c("Left","Right","Midpoint")), plotOutput("plot"), textOutput("result"))
server <- function(input, output, session) {
calc <- reactive({h <- 2/input$n; l <- seq(0,2-h,length.out=input$n); offset <- switch(input$method,Left=0,Right=h,Midpoint=h/2); list(l=l,h=h,y=(l+offset)^2)})
output$plot <- renderPlot({z <- calc(); curve(x^2,0,2,ylim=c(0,4),xlab="x",ylab="f(x)"); rect(z$l,0,z$l+z$h,z$y,border="steelblue",col=adjustcolor("steelblue",.25)); curve(x^2,0,2,add=TRUE,lwd=2)})
output$result <- renderText({z <- calc(); a <- sum(z$h*z$y); sprintf("Approximation %.5f; exact %.5f; absolute error %.5f",a,8/3,abs(a-8/3))})
}
shinyApp(ui, server)
