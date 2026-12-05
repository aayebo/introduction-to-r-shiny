library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
library(ggplot2)
library(DT)
ui <- page_sidebar(title="Student wellness dashboard",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),value_box("Records",textOutput("n")),layout_columns(card(card_header("Study and GPA"),plotOutput("p")),card(card_header("Records"),DTOutput("t"))),p("Synthetic data for education only."))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$n <- renderText(nrow(d()))
 output$p <- renderPlot(ggplot(d(),aes(StudyHours,GPA))+geom_point(alpha=.5)+theme_minimal())
 output$t <- renderDT(datatable(d(),rownames=FALSE,options=list(pageLength=5)))
}
shinyApp(ui,server)
