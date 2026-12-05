library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(fileInput("file","Upload CSV",accept=".csv"),tableOutput("preview"))
server <- function(input,output,session){
 d <- reactive({req(input$file); validate(need(input$file$size<=2e6,"File exceeds 2 MB")); x <- tryCatch(read.csv(input$file$datapath),error=function(e) NULL); validate(need(!is.null(x),"Cannot read CSV")); validate(need("GPA" %in% names(x),"GPA column required")); validate(need(is.numeric(x$GPA)&&nrow(x)>0&&all(is.finite(x$GPA)&x$GPA>=0&x$GPA<=4),"GPA must contain numbers from 0 to 4")); x})
 output$preview <- renderTable(head(d(),10))
}
shinyApp(ui,server)
