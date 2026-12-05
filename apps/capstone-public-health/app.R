library(shiny)
d <- read.csv("public-health.csv")
ui <- fluidPage(titlePanel("Synthetic public health trends"), selectInput("region","Region",unique(d$region)), plotOutput("trend"), tableOutput("table"))
server <- function(input, output, session) {
selected <- reactive({x <- subset(d,region==input$region); x$rate <- 100000*x$cases/x$population; x})
output$trend <- renderPlot({x <- selected(); plot(rate~year,x,type="b",ylab="Cases per 100,000",xlab="Year")})
output$table <- renderTable(selected())
}
shinyApp(ui, server)
