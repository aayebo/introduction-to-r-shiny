library(shiny)
library(metafor)
studies <- read.csv("studies.csv")
ui <- fluidPage(titlePanel("Meta-analysis forest plot"), sidebarLayout(sidebarPanel(selectInput("method","Model",c("REML","FE"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- rma(yi=yi,vi=vi,data=studies,method=input$method); forest(fit,slab=studies$study,atransf=exp,xlab="Risk ratio")
  })
}
shinyApp(ui, server)
