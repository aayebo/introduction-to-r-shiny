library(shiny)
wellness <- read.csv("student-wellness.csv")
library(DT)
ui <- fluidPage(DTOutput("tbl"))
server <- function(input,output,session){
 output$tbl <- renderDT(datatable(wellness,rownames=FALSE,escape=TRUE,filter="top",options=list(pageLength=10)))
}
shinyApp(ui,server)
