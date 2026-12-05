library(shiny)
library(survival)
d <- read.csv("patients.csv")
ui <- fluidPage(titlePanel("Synthetic survival explorer"), sliderInput("age","Minimum age",20,80,20), plotOutput("km"), verbatimTextOutput("model"))
server <- function(input, output, session) {
selected <- reactive({x <- subset(d,age>=input$age); validate(need(nrow(x)>10 && length(unique(x$group))==2 && sum(x$status)>2,"Insufficient observations or events")); x})
output$km <- renderPlot({x <- selected(); plot(survfit(Surv(time,status)~group,x),col=1:2,mark.time=TRUE,xlab="Follow-up time",ylab="Survival probability"); legend("topright",sort(unique(x$group)),col=1:2,lty=1)})
output$model <- renderPrint({x <- selected(); fit <- coxph(Surv(time,status)~group+age,x); print(summary(fit)); print(cox.zph(fit))})
}
shinyApp(ui, server)
