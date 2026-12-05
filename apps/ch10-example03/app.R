library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("One-way ANOVA"), sidebarLayout(sidebarPanel(selectInput("v","Outcome",c("SleepHours","StressScore","GPA"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(y=wellness[[input$v]],g=factor(wellness$Major)); fit <- aov(y~g,data=d); boxplot(y~g,data=d,las=2,col="lightblue",ylab=input$v,main=sprintf("ANOVA p = %.4g",summary(fit)[[1]][1,"Pr(>F)"]))
  })
}
shinyApp(ui, server)
