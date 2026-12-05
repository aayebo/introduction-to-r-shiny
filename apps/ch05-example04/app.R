library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(plotOutput("p",brush="region"), tableOutput("summary"))
server <- function(input, output, session) {
 output$p <- renderPlot(plot(wellness$StudyHours,wellness$GPA,xlab="Study hours",ylab="GPA",pch=19,col="steelblue"))
 selected <- reactive({if(is.null(input$region)) wellness else brushedPoints(wellness,input$region,xvar="StudyHours",yvar="GPA")})
 output$summary <- renderTable({d <- selected(); data.frame(n=nrow(d),mean_GPA=if(nrow(d)) mean(d$GPA) else NA_real_)})
}
shinyApp(ui, server)
