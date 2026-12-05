library(shiny)
d <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Student wellness — synthetic data"),
  selectInput("major", "Major", c("All", sort(unique(d$Major)))),
  plotOutput("p"), verbatimTextOutput("fit"))
server <- function(input, output, session) {
  selected <- reactive(if(input$major == "All") d else d[d$Major == input$major,])
  model <- reactive({
    x <- selected(); validate(need(nrow(x)>3 && length(unique(x$SleepHours))>1,
                                  "Insufficient variation"))
    lm(StressScore ~ SleepHours, data=x)
  })
  output$p <- renderPlot({
    plot(StressScore ~ SleepHours, selected(), pch=19, col="steelblue")
    abline(model(), col="darkorange", lwd=2)
  })
  output$fit <- renderPrint(summary(model()))
}
shinyApp(ui, server)
