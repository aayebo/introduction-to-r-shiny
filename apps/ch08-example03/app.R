library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v","Variable",c("GPA","SleepHours","StressScore")),plotOutput("p"),downloadButton("png","Download figure"))
server <- function(input,output,session){
 p <- reactive(ggplot(wellness,aes(x=.data[[input$v]]))+geom_histogram(bins=15,fill="steelblue",color="white")+theme_minimal())
 output$p <- renderPlot(p())
 output$png <- downloadHandler(filename=function() "histogram.png",content=function(file) ggsave(file,plot=p(),device="png",width=7,height=4,dpi=300))
}
shinyApp(ui,server)
