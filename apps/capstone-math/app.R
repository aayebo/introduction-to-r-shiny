library(shiny)
css <- "body{background:#f4f7fa;color:#15334d;font-family:system-ui,sans-serif}.hero{background:#10334f;color:white;padding:24px;border-radius:12px;margin:18px 0}.hero h2{margin:0 0 8px}.panelx{background:white;border:1px solid #dce5eb;border-radius:12px;padding:20px;margin-bottom:16px}.metric{background:#eaf5f5;border-radius:8px;padding:14px;margin-bottom:12px;font-size:18px}.metric strong{display:block;font-size:13px;color:#176b75}.btn-primary{background:#087f8c;border-color:#087f8c}.well{background:white}"
metric <- function(label,id) div(class="metric",strong(label),textOutput(id))
hero <- function(title,subtitle) div(class="hero",h2(title),p(subtitle))
ui <- fluidPage(tags$head(tags$style(HTML(css))),hero("Integration Laboratory","Explore Riemann sums and convergence for f(x) = x² on [0, 2]."),fluidRow(column(4,div(class="panelx",sliderInput("n","Number of rectangles",1,100,10),radioButtons("method","Integration method",c("Left","Midpoint","Right"),"Midpoint"),actionButton("reset","Reset experiment"),hr(),h4("Guided investigation"),p("Compare all three rules at n = 5, 10 and 50. Which converges fastest? Explain why the left rule underestimates."))),column(8,div(class="panelx",fluidRow(column(4,metric("Approximation","approx")),column(4,metric("Exact integral","exact")),column(4,metric("Absolute error","error"))),plotOutput("plot"),textOutput("result"),hr(),textOutput("interpret")))))
server <- function(input,output,session){
observeEvent(input$reset,{updateSliderInput(session,"n",value=10);updateRadioButtons(session,"method",selected="Midpoint")})
calc <- reactive({h <- 2/input$n; l <- seq(0,2-h,length.out=input$n); offset <- switch(input$method,Left=0,Right=h,Midpoint=h/2); list(l=l,h=h,y=(l+offset)^2)})
a <- reactive({z <- calc();sum(z$h*z$y)})
output$approx <- renderText(sprintf("%.5f",a()))
output$exact <- renderText(sprintf("%.5f",8/3))
output$error <- renderText(sprintf("%.5f",abs(a()-8/3)))
output$plot <- renderPlot({z <- calc();par(mar=c(4,4,2,1),bty="l");plot(0,0,type="n",xlim=c(0,2),ylim=c(0,4.2),xlab="x",ylab="f(x)");grid(col="#e2e8ed");rect(z$l,0,z$l+z$h,z$y,border="#087f8c",col=adjustcolor("#087f8c",.22));curve(x^2,0,2,add=TRUE,lwd=3,col="#10334f")})
output$result <- renderText(sprintf("Approximation %.5f; exact %.5f; absolute error %.5f",a(),8/3,abs(a()-8/3)))
output$interpret <- renderText(sprintf("The %s rule %s the integral. Increase n to examine convergence.",tolower(input$method),if(a()>8/3) "overestimates" else "underestimates"))
}
shinyApp(ui,server)
