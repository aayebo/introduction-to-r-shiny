library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_sidebar(title="Wellness overview",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),card(card_header("GPA distribution"),plotOutput("p")))
server <- function(input,output,session){
 output$p <- renderPlot({d <- if(input$major=="All") wellness else subset(wellness,Major==input$major); hist(d$GPA,main="",xlab="GPA",col="steelblue")})
}
shinyApp(ui,server)
