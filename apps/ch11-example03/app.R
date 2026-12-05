library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Logistic regression"), sidebarLayout(sidebarPanel(selectInput("x","Predictor",c("StudyHours","SleepHours","StressScore"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(x=wellness[[input$x]],y=as.integer(wellness$GPA>=3)); fit <- glm(y~x,data=d,family=binomial()); grid <- data.frame(x=seq(min(d$x),max(d$x),length.out=100)); plot(d$x,jitter(d$y,amount=.025),ylim=c(-.05,1.05),xlab=input$x,ylab="Probability of GPA >= 3",col="gray"); lines(grid$x,predict(fit,grid,type="response"),col="blue",lwd=3)
  })
}
shinyApp(ui, server)
