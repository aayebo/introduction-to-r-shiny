library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(selectInput("major","Major",c("All",unique(wellness$Major))),tableOutput("preview"),downloadButton("csv","Download CSV"))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$preview <- renderTable(head(d()))
 output$csv <- downloadHandler(filename=function() "wellness-subset.csv",content=function(file) write.csv(d(),file,row.names=FALSE))
}
shinyApp(ui,server)
