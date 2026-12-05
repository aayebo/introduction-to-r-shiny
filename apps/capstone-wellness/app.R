library(shiny)
d <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Synthetic wellness explorer"), selectInput("major","Major",c("All",sort(unique(d$Major)))), plotOutput("plot"), verbatimTextOutput("fit"), downloadButton("csv","Download selection"))
server <- function(input, output, session) {
selected <- reactive(if(input$major == "All") d else subset(d, Major == input$major))
output$plot <- renderPlot({x <- selected(); plot(StressScore ~ SleepHours, x, pch=19); if(length(unique(x$SleepHours))>1) abline(lm(StressScore ~ SleepHours,x),col="steelblue")})
output$fit <- renderPrint({x <- selected(); validate(need(nrow(x)>3 && length(unique(x$SleepHours))>1,"Insufficient variation")); summary(lm(StressScore ~ SleepHours,x))})
output$csv <- downloadHandler(filename=function() "selection.csv",content=function(file) write.csv(selected(),file,row.names=FALSE))
}
shinyApp(ui, server)
