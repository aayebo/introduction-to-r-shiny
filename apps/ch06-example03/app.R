library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(selectInput("v","Variable",c("GPA","SleepHours","StressScore")),tableOutput("s"))
server <- function(input,output,session){
 output$s <- renderTable({x <- wellness[[input$v]]; x[1:5] <- NA; z <- x[!is.na(x)]; data.frame(total=length(x),available=length(z),missing=sum(is.na(x)),mean=if(length(z)) mean(z) else NA_real_,sd=if(length(z)>1) sd(z) else NA_real_)})
}
shinyApp(ui,server)
