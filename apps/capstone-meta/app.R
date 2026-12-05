library(shiny)
library(metafor)
d <- read.csv("studies.csv")
ui <- fluidPage(titlePanel("Synthetic meta-analysis"), selectInput("method","Model",c("REML","FE")), selectInput("omit","Omit study",c("None",d$study)), plotOutput("forest"), verbatimTextOutput("result"))
server <- function(input, output, session) {
fit <- reactive({x <- subset(d,study!=input$omit); rma(yi,vi,data=x,method=input$method,slab=study)})
output$forest <- renderPlot(forest(fit(),atransf=exp,xlab="Risk ratio"))
output$result <- renderPrint(print(fit()))
}
shinyApp(ui, server)
