library(shiny)
library(survival)
patients <- read.csv("patients.csv")
patients$group <- factor(patients$group)
ui <- fluidPage(titlePanel("Cox proportional hazards"), sidebarLayout(sidebarPanel(checkboxInput("age","Adjust for age",TRUE)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- coxph(if(input$age) Surv(time,status)~group+age else Surv(time,status)~group,data=patients); ci <- exp(confint(fit)); hr <- exp(coef(fit)); y <- seq_along(hr); plot(hr,y,log="x",xlim=range(c(ci,1)),yaxt="n",ylim=c(.5,length(hr)+.5),ylab="",xlab="Hazard ratio",pch=19); axis(2,at=y,labels=names(hr),las=1); segments(ci[,1],y,ci[,2],y); abline(v=1,lty=2)
  })
}
shinyApp(ui, server)
