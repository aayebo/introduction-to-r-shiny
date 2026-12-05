library(shiny)
ui <- fluidPage(titlePanel("Known-SD confidence interval"), sidebarLayout(sidebarPanel(numericInput("m","Sample mean",50), numericInput("s","Population SD",12,min=.01), numericInput("n","Sample size",36,min=1,step=1), selectInput("cl","Confidence",c(.90,.95,.99),selected=.95)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(is.finite(input$m),input$s>0,input$n>=1,input$n==floor(input$n)); e <- qnorm((1+as.numeric(input$cl))/2)*input$s/sqrt(input$n); plot(c(input$m-e,input$m+e),c(1,1),type="b",pch=19,yaxt="n",ylab="",xlab="Mean",main="Known-SD z interval"); points(input$m,1,pch=19,col="red")
  })
}
shinyApp(ui, server)
