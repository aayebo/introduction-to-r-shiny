library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_navbar(title="Student wellness",nav_panel("Overview",card(tableOutput("s"))),nav_panel("Explore",card(plotOutput("p"))),nav_panel("About",p("Synthetic teaching data; not evidence about actual students.")))
server <- function(input,output,session){
 output$s <- renderTable(data.frame(records=nrow(wellness),mean_GPA=mean(wellness$GPA)))
 output$p <- renderPlot(plot(wellness$SleepHours,wellness$StressScore,xlab="Sleep hours",ylab="Stress score",pch=19))
}
shinyApp(ui,server)
