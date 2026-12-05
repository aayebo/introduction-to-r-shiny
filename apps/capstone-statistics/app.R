library(shiny)
css <- "body{background:#f4f7fa;color:#15334d;font-family:system-ui,sans-serif}.hero{background:#10334f;color:white;padding:24px;border-radius:12px;margin:18px 0}.hero h2{margin:0 0 8px}.panelx{background:white;border:1px solid #dce5eb;border-radius:12px;padding:20px;margin-bottom:16px}.metric{background:#eaf5f5;border-radius:8px;padding:14px;margin-bottom:12px;font-size:18px}.metric strong{display:block;font-size:13px;color:#176b75}.btn-primary{background:#087f8c;border-color:#087f8c}.well{background:white}"
metric <- function(label,id) div(class="metric",strong(label),textOutput(id))
hero <- function(title,subtitle) div(class="hero",h2(title),p(subtitle))
ui <- fluidPage(tags$head(tags$style(HTML(css))),hero("Sampling and Inference Laboratory","Investigate sampling variability and confidence interval coverage."),fluidRow(column(4,div(class="panelx",sliderInput("n","Sample size",2,100,30),sliderInput("mu","Population mean",-3,3,0),actionButton("run","Simulate",class="btn-primary"),actionButton("reset","Reset"),hr(),h4("Guided investigation"),p("Compare n = 10 and n = 90. How does standard error change? Repeat the simulation and compare coverage with 95%."),p("Population: normal, standard deviation 1; 1,000 repeated samples."))),column(8,div(class="panelx",fluidRow(column(4,metric("Empirical SE","emp")),column(4,metric("Theoretical SE","theory")),column(4,metric("95% CI coverage","coverage"))),plotOutput("plot"),textOutput("interpret"),verbatimTextOutput("summary")))))
server <- function(input,output,session){
observeEvent(input$reset,{updateSliderInput(session,"n",value=30);updateSliderInput(session,"mu",value=0)})
sim <- reactive({input$run;n <- input$n;mu <- input$mu;x <- matrix(rnorm(1000*n,mu,1),nrow=n);list(m=colMeans(x),mu=mu,n=n)})
coverage <- reactive({z <- sim();mean(abs(z$m-z$mu)<=qnorm(.975)/sqrt(z$n))})
output$emp <- renderText(sprintf("%.4f",sd(sim()$m)))
output$theory <- renderText(sprintf("%.4f",1/sqrt(sim()$n)))
output$coverage <- renderText(sprintf("%.1f%%",100*coverage()))
output$plot <- renderPlot({z <- sim();par(mar=c(4,4,2,1),bty="l");hist(z$m,breaks=25,probability=TRUE,main="Sampling distribution of the mean",xlab="Sample mean",col="#b9dfe2",border="white");curve(dnorm(x,z$mu,1/sqrt(z$n)),add=TRUE,col="#10334f",lwd=2);abline(v=z$mu,col="#b44b35",lwd=2,lty=2)})
output$summary <- renderPrint({z <- sim();c(empirical_SE=sd(z$m),theoretical_SE=1/sqrt(z$n),coverage=coverage())})
output$interpret <- renderText("The navy curve is the theoretical sampling density; the dashed line marks the population mean. Coverage uses known-sigma 95% z intervals.")
}
shinyApp(ui,server)
