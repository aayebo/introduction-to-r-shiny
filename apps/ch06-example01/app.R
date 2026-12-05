library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(checkboxGroupInput("major","Major",unique(wellness$Major),selected=unique(wellness$Major)), sliderInput("sleep","Sleep hours",3,10,c(3,10)),textOutput("n"),tableOutput("rows"))
server <- function(input,output,session){
 filtered <- reactive(subset(wellness, Major %in% input$major & SleepHours >= input$sleep[1] & SleepHours <= input$sleep[2]))
 output$n <- renderText(paste("Records:",nrow(filtered())))
 output$rows <- renderTable(head(filtered(),10))
}
shinyApp(ui,server)
