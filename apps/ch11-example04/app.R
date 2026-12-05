library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Holdout prediction"), sidebarLayout(sidebarPanel(sliderInput("seed","Split seed",1,100,42), checkboxGroupInput("x","Predictors",c("StudyHours","SleepHours","StressScore"),selected="StudyHours")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(length(input$x)>0); set.seed(input$seed); train <- sample(seq_len(nrow(wellness)),floor(.7*nrow(wellness))); fit <- lm(reformulate(input$x,response="GPA"),wellness[train,]); test <- wellness[-train,]; pred <- predict(fit,test); plot(test$GPA,pred,xlab="Observed GPA",ylab="Predicted GPA",main=sprintf("Holdout RMSE %.3f",sqrt(mean((test$GPA-pred)^2)))); abline(0,1,col="red")
  })
}
shinyApp(ui, server)
