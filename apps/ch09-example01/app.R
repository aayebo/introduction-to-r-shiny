library(shiny)
css <- "body{background:#f4f7fa;color:#15334d;font-family:system-ui,sans-serif}.hero{background:#10334f;color:white;padding:24px;border-radius:12px;margin:18px 0}.hero h2{margin:0 0 8px}.panelx{background:white;border:1px solid #dce5eb;border-radius:12px;padding:20px;margin-bottom:16px}.metric{background:#eaf5f5;border-radius:8px;padding:14px;margin-bottom:12px;font-size:18px}.metric strong{display:block;font-size:13px;color:#176b75}.btn-primary{background:#087f8c;border-color:#087f8c}.well{background:white}"
metric <- function(label,id) div(class="metric",strong(label),textOutput(id))
hero <- function(title,subtitle) div(class="hero",h2(title),p(subtitle))
ui <- fluidPage(tags$head(tags$style(HTML(css))),hero("Normal Probability Explorer","Connect normal curves, standardized scores and tail probabilities."),fluidRow(column(4,div(class="panelx",sliderInput("mu","Mean",-3,3,0),sliderInput("s","Standard deviation",0.5,3,1),sliderInput("q","Cutoff",-6,6,1.96,step=.01),radioButtons("tail","Probability",c("Left tail"="left","Right tail"="right")),actionButton("reset","Reset"),hr(),h4("Guided investigation"),p("Set mean = 0, SD = 1 and cutoff = 1.96. Compare both tails. Then change the standard deviation and explain the result."))),column(8,div(class="panelx",fluidRow(column(6,metric("Selected probability","prob")),column(6,metric("Standardized z-score","z"))),plotOutput("p"),textOutput("interpret")))))
server <- function(input,output,session){
observeEvent(input$reset,{updateSliderInput(session,"mu",value=0);updateSliderInput(session,"s",value=1);updateSliderInput(session,"q",value=1.96);updateRadioButtons(session,"tail",selected="left")})
prob <- reactive(pnorm(input$q,input$mu,input$s,lower.tail=input$tail=="left"))
output$prob <- renderText(sprintf("%.5f (%.2f%%)",prob(),100*prob()))
output$z <- renderText(sprintf("%.3f",(input$q-input$mu)/input$s))
output$p <- renderPlot({lo <- min(input$mu-5*input$s,input$q);hi <- max(input$mu+5*input$s,input$q);x <- sort(unique(c(seq(lo,hi,length.out=1000),input$q)));y <- dnorm(x,input$mu,input$s);par(mar=c(4,4,2,1),bty="l");plot(x,y,type="n",xlab="Value",ylab="Density");i <- if(input$tail=="left") x<=input$q else x>=input$q;if(any(i)) polygon(c(x[i],rev(x[i])),c(y[i],rep(0,sum(i))),col="#b9dfe2",border=NA);lines(x,y,col="#10334f",lwd=3);abline(v=input$q,col="#087f8c",lty=2,lwd=2)})
output$interpret <- renderText(sprintf("The shaded %s represents probability %.5f. The numerical probability includes the full infinite tail.",input$tail,prob()))
}
shinyApp(ui,server)
