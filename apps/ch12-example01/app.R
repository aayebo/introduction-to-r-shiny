library(shiny)
ui <- fluidPage(titlePanel("Risk comparison"), sidebarLayout(sidebarPanel(numericInput("a","Exposed events",20,min=1), numericInput("b","Exposed total",100,min=1), numericInput("c","Unexposed events",10,min=1), numericInput("d","Unexposed total",100,min=1)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    v <- c(input$a,input$b,input$c,input$d); req(all(is.finite(v)),all(v==floor(v)),all(v>0),input$a<=input$b,input$c<=input$d); r <- c(input$a/input$b,input$c/input$d); barplot(r,names.arg=c("Exposed","Unexposed"),ylim=c(0,1),col="steelblue",ylab="Risk",main=sprintf("Risk ratio %.2f; difference %.2f",r[1]/r[2],r[1]-r[2]))
  })
}
shinyApp(ui, server)
