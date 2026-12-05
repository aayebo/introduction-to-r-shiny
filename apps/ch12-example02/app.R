library(shiny)
library(survival)
patients <- read.csv("patients.csv")
patients$group <- factor(patients$group)
ui <- fluidPage(titlePanel("Kaplan–Meier curves"), sidebarLayout(sidebarPanel(checkboxInput("group","Stratify by group",TRUE)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- if(input$group) survfit(Surv(time,status)~group,data=patients) else survfit(Surv(time,status)~1,data=patients); plot(fit,mark.time=TRUE,col=c("steelblue","darkorange"),xlab="Months",ylab="Estimated survival",conf.int=TRUE); if(input$group) legend("topright",legend=levels(patients$group),col=c("steelblue","darkorange"),lty=1,bty="n")
  })
}
shinyApp(ui, server)
