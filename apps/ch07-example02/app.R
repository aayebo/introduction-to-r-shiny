library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_sidebar(title="Wellness metrics",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),layout_columns(value_box("Records",textOutput("n")),value_box("Mean GPA",textOutput("gpa")),value_box("Mean sleep (hours)",textOutput("sleep"))))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$n <- renderText(nrow(d())); output$gpa <- renderText(sprintf("%.2f",mean(d()$GPA))); output$sleep <- renderText(sprintf("%.1f",mean(d()$SleepHours)))
}
shinyApp(ui,server)
