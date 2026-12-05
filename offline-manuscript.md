# Welcome

Learn to turn R analyses into interactive web applications through practical examples in statistics, mathematics and research.

## Start learning

- Foundations of R Shiny
- Interactive data visualization
- Statistical simulation
- Shiny modules
- Application gallery

## How to use this book

Read each chapter, reproduce the worked examples in R, and then complete the guided laboratory and independent project. Download application archives from the gallery, extract them, and run `shiny::runApp()` with the extracted application directory. Browser demonstrations are available only after the optional export and integration step described in the README.

All synthetic datasets are for educational use, not clinical decision-making.


# Preface

The ability to analyze data is essential, but communicating analytical results through accessible and interactive applications is equally important. R Shiny combines the statistical computing capabilities of R with web technologies, enabling researchers, educators and analysts to create interactive tools without extensive web development experience.

This book emphasizes learning through exploration, experimentation and meaningful applications. Readers progress from simple interfaces to reactive programming, statistical dashboards, research tools and maintainable applications. Examples draw on mathematics, statistics, education and biomedical research, with attention to reproducibility, accessibility and responsible interpretation.

Basic familiarity with R is helpful; the appendices provide supplementary programming guidance. Readers are encouraged to examine the source code, change parameters and investigate the consequences of their changes. The goal is to become an independent developer who can translate analytical ideas into reliable and meaningful interactive applications.

Abraham Ayebo


# Chapter 1 — Getting Started with R Shiny

## Learning objectives

- Explain and apply from scripts to applications.
- Explain and apply installation and setup.
- Explain and apply the smallest useful application.
- Explain and apply a histogram explorer.
- Explain and apply reading and modifying an application.

## Motivating question

How can we develop a reliable histogram explorer that another person can use without editing R code?

## From scripts to applications

A conventional R script runs a sequence of instructions and produces a result. A Shiny application instead waits for user actions. A researcher can change a histogram bin count without editing the script. The underlying statistical operation remains the same; the difference is how and when it is invoked.

```r
hist(faithful$waiting, breaks = 20)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Installation and setup

Install R first, then an editor such as RStudio. Install packages once per R library, but load them in each new session. Create a separate folder for each application and save its code as app.R. Run the application from that folder using shiny::runApp(). The browser is the interface; the R process performs computations. Closing the browser tab does not necessarily stop the R process.

```r
install.packages("shiny")
# Run in a separate command after installation:
# shiny::runApp("path/to/app")
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## The smallest useful application

The UI describes what the reader sees. The server defines how outputs are calculated. shinyApp combines these two objects. The identifier greeting connects textOutput to output$greeting; it is not the visible label.

```r
library(shiny)
ui <- fluidPage(textInput("name", "Your name", "Reader"), textOutput("greeting"))
server <- function(input, output, session) {
  output$greeting <- renderText(paste("Welcome,", input$name))
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## A histogram explorer

The faithful dataset contains eruption duration and waiting time for Old Faithful geyser. The slider requests a number of breaks; hist may choose a nearby convenient number of bins. Changing the slider changes the representation, not the observations. Compare coarse and fine binning before making claims about distribution shape.

```r
library(shiny)
ui <- fluidPage(titlePanel("Waiting times"), sliderInput("bins", "Requested bins", 5, 50, 20), plotOutput("histogram"))
server <- function(input, output, session) {
  output$histogram <- renderPlot({
    hist(faithful$waiting, breaks = input$bins, col = "steelblue", border = "white", main = "Waiting times", xlab = "Minutes")
  })
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Reading and modifying an application

Trace the identifier bins from the slider to input$bins. Trace histogram from plotOutput to output$histogram. A mismatch in spelling prevents the intended connection. Keep identifiers stable when changing visible labels. Modify one feature at a time and test the result before proceeding.

```r
names(faithful)
summary(faithful$waiting)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Guided laboratory

Use the final application in this chapter as your starting point. Save a separate copy as app.R. Add a variable selector for waiting time or eruption duration, update axis labels and add a numerical summary. Compare three bin settings and explain why the shape appears different. Record expected and observed behavior for each test.


## Extended worked investigation: Input and output contracts

A histogram is a count of observations within intervals, not a density unless explicitly normalized. Changing bins changes the representation, not the observations. Keep the dataset fixed when comparing settings.

```r
hist(faithful$waiting, breaks = 15, xlab = "Waiting time (minutes)", main = "Waiting times")
```

**Interpretation.** Compare 5 and 30 breaks; the apparent peaks can change while the sample mean remains fixed.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the central idea of from scripts to applications in your own words. Identify a situation in which it is useful.

2. Modify Example 1 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

3. Explain the central idea of installation and setup in your own words. Identify a situation in which it is useful.

4. Modify Example 2 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

5. Explain the central idea of the smallest useful application in your own words. Identify a situation in which it is useful.

6. Modify Example 3 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

7. Explain the central idea of a histogram explorer in your own words. Identify a situation in which it is useful.

8. Modify Example 4 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

9. Explain the central idea of reading and modifying an application in your own words. Identify a situation in which it is useful.

10. Modify Example 5 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

## Independent project

**Histogram explorer.** Add a variable selector for waiting time or eruption duration, update axis labels and add a numerical summary. Compare three bin settings and explain why the shape appears different. Submit the application source, a README explaining how to run it, and a short test report.

## Assessment rubric

| Criterion | Points |
|---|---:|
| Correct functionality | 40 |
| Explanation and interpretation | 25 |
| Interface clarity | 20 |
| Testing and reproducibility | 15 |

## Troubleshooting

If an application fails to start, check package installation and syntax. If an output is blank, check matching identifiers and renderer types. Read the R console for errors; do not expose internal error details in a public application. Test valid, boundary and invalid inputs.

## Summary

This chapter developed the following skills: from scripts to applications; installation and setup; the smallest useful application; a histogram explorer; reading and modifying an application. The independent project integrates these skills into a complete application.

## Further reading

- [Shiny for R](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)


# Chapter 2 — Designing the User Interface

## Learning objectives

- Explain and apply designing for a task.
- Explain and apply choosing input controls.
- Explain and apply layouts and visual hierarchy.
- Explain and apply tabs and conditional content.
- Explain and apply modern interfaces with bslib.

## Motivating question

How can we develop a reliable student wellness questionnaire that another person can use without editing R code?

## Designing for a task

Start with the question the user needs to answer. A wellness questionnaire should group related inputs and avoid asking for names or identifiers. Distinguish an input label from its internal identifier. A good interface makes units, ranges and defaults explicit.

```r
library(shiny)
ui <- fluidPage(numericInput("sleep", "Sleep (hours per night)", 7, min = 0, max = 24))
shinyApp(ui, function(input, output, session) {})
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Choosing input controls

Use sliders for bounded quantities, numeric inputs for precise values, select inputs for mutually exclusive categories and checkboxes for multiple selections. The input type affects the R value returned: a selectInput generally returns a character value, whereas numericInput returns a number.

```r
library(shiny)
ui <- fluidPage(
  sliderInput("stress", "Stress rating (0–10)", 0, 10, 5),
  selectInput("transport", "Primary transport", c("Walk", "Bus", "Car")),
  checkboxGroupInput("activities", "Activities", c("Reading", "Exercise", "Music")),
  verbatimTextOutput("values")
)
server <- function(input, output, session) {
  output$values <- renderPrint(list(stress = input$stress, transport = input$transport, activities = input$activities))
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Layouts and visual hierarchy

A sidebar is useful when a small set of controls governs a larger output area. Avoid placing every control in a single long row. On narrow screens columns may stack. Use descriptive headings and test keyboard navigation.

```r
library(shiny)
ui <- fluidPage(titlePanel("Wellness explorer"), sidebarLayout(sidebarPanel(sliderInput("sleep", "Sleep (hours)", 0, 12, 7)), mainPanel(textOutput("summary"))))
server <- function(input, output, session) {
  output$summary <- renderText(paste("Reported sleep:", input$sleep, "hours"))
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Tabs and conditional content

Tabs separate related tasks without requiring separate applications. conditionalPanel uses a JavaScript expression evaluated in the browser; it hides or shows content but does not provide security. A hidden input can still retain a value.

```r
library(shiny)
ui <- fluidPage(checkboxInput("details", "Show optional details"), conditionalPanel("input.details", textInput("note", "Optional non-identifying note")), tabsetPanel(tabPanel("Overview", textOutput("status")), tabPanel("Help", p("This is a demonstration only."))))
server <- function(input, output, session) { output$status <- renderText(if (isTRUE(input$details)) "Details visible" else "Details hidden") }
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Modern interfaces with bslib

Bootstrap-based layouts provide responsive components and consistent styling. Use bslib::page_sidebar for a modern application. Install bslib before running this example. Color should supplement, not replace, textual meaning.

```r
library(shiny)
library(bslib)
ui <- page_sidebar(title = "Wellness questionnaire", sidebar = sidebar(numericInput("sleep", "Sleep (hours)", 7, min = 0, max = 24), sliderInput("stress", "Stress (0–10)", 0, 10, 5)), card(card_header("Your responses"), textOutput("summary")))
server <- function(input, output, session) {
  output$summary <- renderText({
    req(input$sleep)
    validate(need(input$sleep >= 0 && input$sleep <= 24, "Enter 0–24 hours."))
    paste("Sleep:", input$sleep, "hours; stress:", input$stress)
  })
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Guided laboratory

Use the final application in this chapter as your starting point. Save a separate copy as app.R. Build a questionnaire with study hours, sleep, stress and transport. Provide a review tab and clear units. Do not collect identifiers or store responses. Test at a narrow viewport. Record expected and observed behavior for each test.


## Extended worked investigation: Interface state

A visible label explains a control to the reader; an identifier connects it to server code. Two controls with the same ID create ambiguity. Group controls by task rather than by R function.

```r
shiny::selectInput("variable", "Variable", choices = c("Waiting time" = "waiting", "Duration" = "eruptions"))
```

**Interpretation.** The displayed label is Waiting time, but the value returned is waiting.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the central idea of designing for a task in your own words. Identify a situation in which it is useful.

2. Modify Example 1 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

3. Explain the central idea of choosing input controls in your own words. Identify a situation in which it is useful.

4. Modify Example 2 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

5. Explain the central idea of layouts and visual hierarchy in your own words. Identify a situation in which it is useful.

6. Modify Example 3 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

7. Explain the central idea of tabs and conditional content in your own words. Identify a situation in which it is useful.

8. Modify Example 4 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

9. Explain the central idea of modern interfaces with bslib in your own words. Identify a situation in which it is useful.

10. Modify Example 5 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

## Independent project

**Student wellness questionnaire.** Build a questionnaire with study hours, sleep, stress and transport. Provide a review tab and clear units. Do not collect identifiers or store responses. Test at a narrow viewport. Submit the application source, a README explaining how to run it, and a short test report.

## Assessment rubric

| Criterion | Points |
|---|---:|
| Correct functionality | 40 |
| Explanation and interpretation | 25 |
| Interface clarity | 20 |
| Testing and reproducibility | 15 |

## Troubleshooting

If an application fails to start, check package installation and syntax. If an output is blank, check matching identifiers and renderer types. Read the R console for errors; do not expose internal error details in a public application. Test valid, boundary and invalid inputs.

## Summary

This chapter developed the following skills: designing for a task; choosing input controls; layouts and visual hierarchy; tabs and conditional content; modern interfaces with bslib. The independent project integrates these skills into a complete application.

## Further reading

- [Shiny for R](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)


# Chapter 3 — Understanding Server-Side Programming

## Learning objectives

- Explain and apply the server function and sessions.
- Explain and apply matching outputs and renderers.
- Explain and apply validating user inputs.
- Explain and apply separating calculation from presentation.
- Explain and apply a descriptive statistics calculator.

## Motivating question

How can we develop a reliable descriptive statistics calculator that another person can use without editing R code?

## The server function and sessions

The server function is called for each user session. Objects created inside it belong to that session. Objects outside may be shared across sessions in the same R process. Avoid placing mutable user-specific data in global variables.

```r
library(shiny)
ui <- fluidPage(textInput("label", "Label"), textOutput("result"))
server <- function(input, output, session) { output$result <- renderText(input$label) }
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Matching outputs and renderers

A text output displays character results, a plot output displays graphics, and a table output displays tabular data. renderPrint captures printed R output. Match each renderer to its UI container.

```r
library(shiny)
ui <- fluidPage(verbatimTextOutput("stats"), tableOutput("rows"), plotOutput("plot"))
server <- function(input, output, session) {
 output$stats <- renderPrint(summary(mtcars$mpg))
 output$rows <- renderTable(head(mtcars[, c("mpg", "wt")]))
 output$plot <- renderPlot(plot(mtcars$wt, mtcars$mpg, xlab = "Weight (1000 lb)", ylab = "Miles per gallon"))
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Validating user inputs

Browser constraints are not a substitute for server validation. req stops computation silently when required values are unavailable. validate and need provide informative messages. Check that data are finite and that sample sizes meet the requirements of the statistic.

```r
library(shiny)
ui <- fluidPage(textInput("numbers", "Comma-separated numbers", "2,4,6"), textOutput("mean"))
server <- function(input, output, session) {
 output$mean <- renderText({
  x <- suppressWarnings(as.numeric(trimws(strsplit(input$numbers, ",", fixed = TRUE)[[1]])))
  validate(need(length(x) > 0 && all(is.finite(x)), "Enter valid finite numbers."))
  paste("Mean:", mean(x))
 })
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Separating calculation from presentation

Pure helper functions are easier to test than calculations embedded inside render functions. A pure function receives explicit arguments and returns a result without changing external state. For sample standard deviation, at least two observations are needed.

```r
describe <- function(x) {
 stopifnot(length(x) >= 2, all(is.finite(x)))
 data.frame(n = length(x), mean = mean(x), median = median(x), sd = sd(x))
}
describe(c(2, 4, 6))
stopifnot(describe(c(2, 4, 6))$sd == 2)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## A descriptive statistics calculator

Combine validation and a helper function. The table and histogram summarize the same observations. The histogram is exploratory; for small samples a dot plot may be more informative.

```r
library(shiny)
ui <- fluidPage(textInput("numbers", "Comma-separated observations", "2,4,6,8"), tableOutput("stats"), plotOutput("hist"))
server <- function(input, output, session) {
 parse <- function() {
  x <- suppressWarnings(as.numeric(trimws(strsplit(input$numbers, ",", fixed = TRUE)[[1]])))
  validate(need(length(x) >= 2 && all(is.finite(x)), "Enter at least two finite numbers."))
  x
 }
 output$stats <- renderTable({x <- parse(); data.frame(n=length(x), mean=mean(x), median=median(x), sd=sd(x))})
 output$hist <- renderPlot(hist(parse(), main="Observations", xlab="Value"))
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Guided laboratory

Use the final application in this chapter as your starting point. Save a separate copy as app.R. Extend the calculator with quartiles and IQR. Test constant data, invalid text, negative numbers and a single observation. Explain the distinction between sample standard deviation and population standard deviation. Record expected and observed behavior for each test.


## Extended worked investigation: Server computation

Separate numerical computation from presentation. An output should not be the source of another output; both should consume the same reactive calculation. This makes testing easier.

```r
summary_stats <- function(x) c(mean = mean(x), sd = sd(x))
summary_stats(c(2, 4, 6))
```

**Interpretation.** The mean is 4 and the sample standard deviation is 2.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the central idea of the server function and sessions in your own words. Identify a situation in which it is useful.

2. Modify Example 1 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

3. Explain the central idea of matching outputs and renderers in your own words. Identify a situation in which it is useful.

4. Modify Example 2 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

5. Explain the central idea of validating user inputs in your own words. Identify a situation in which it is useful.

6. Modify Example 3 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

7. Explain the central idea of separating calculation from presentation in your own words. Identify a situation in which it is useful.

8. Modify Example 4 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

9. Explain the central idea of a descriptive statistics calculator in your own words. Identify a situation in which it is useful.

10. Modify Example 5 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

## Independent project

**Descriptive statistics calculator.** Extend the calculator with quartiles and IQR. Test constant data, invalid text, negative numbers and a single observation. Explain the distinction between sample standard deviation and population standard deviation. Submit the application source, a README explaining how to run it, and a short test report.

## Assessment rubric

| Criterion | Points |
|---|---:|
| Correct functionality | 40 |
| Explanation and interpretation | 25 |
| Interface clarity | 20 |
| Testing and reproducibility | 15 |

## Troubleshooting

If an application fails to start, check package installation and syntax. If an output is blank, check matching identifiers and renderer types. Read the R console for errors; do not expose internal error details in a public application. Test valid, boundary and invalid inputs.

## Summary

This chapter developed the following skills: the server function and sessions; matching outputs and renderers; validating user inputs; separating calculation from presentation; a descriptive statistics calculator. The independent project integrates these skills into a complete application.

## Further reading

- [Shiny for R](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)


# Chapter 4 — Reactive Programming

## Learning objectives

- Explain and apply dependencies and invalidation.
- Explain and apply reactive values and state.
- Explain and apply event-driven computation.
- Explain and apply observers and side effects.
- Explain and apply probability calculator.

## Motivating question

How can we develop a reliable interactive probability calculator that another person can use without editing R code?

## Dependencies and invalidation

Shiny tracks reactive reads while a reactive consumer executes. When an input changes, dependent computations become invalidated. Reactive expressions are lazy and cache their result until invalidated. Outputs and observers act as consumers. This is not the same as repeatedly executing the entire script.

```r
library(shiny)
ui <- fluidPage(sliderInput("x", "Value", 0, 10, 3), textOutput("square"), textOutput("double"))
server <- function(input, output, session) {
 squared <- reactive(input$x^2)
 output$square <- renderText(squared())
 output$double <- renderText(2 * squared())
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Reactive values and state

reactiveVal stores one mutable value; reactiveValues stores named values. Reading creates a dependency in a reactive context. Writing invalidates consumers. Use state only when necessary, rather than duplicating values that can be derived directly from inputs.

```r
library(shiny)
ui <- fluidPage(actionButton("add", "Add one"), actionButton("reset", "Reset"), textOutput("count"))
server <- function(input, output, session) {
 count <- reactiveVal(0L)
 observeEvent(input$add, count(count() + 1L))
 observeEvent(input$reset, count(0L))
 output$count <- renderText(count())
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Event-driven computation

Some calculations should run only when requested. bindEvent restricts invalidation to a specified event. The resulting values represent the inputs at the time the event was processed, not necessarily the currently displayed controls. Label results accordingly.

```r
library(shiny)
ui <- fluidPage(numericInput("n", "Sample size", 30, min=1, max=10000), actionButton("run", "Simulate"), textOutput("result"))
server <- function(input, output, session) {
 result <- reactive({
  n <- input$n
  validate(need(is.finite(n) && n >= 1 && n <= 10000 && n == floor(n), "Enter an integer from 1 to 10000."))
  paste("Simulated mean for n =", n, ":", round(mean(rnorm(n)), 3))
 }) |> bindEvent(input$run, ignoreInit=TRUE)
 output$result <- renderText(result())
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Observers and side effects

Observers are appropriate for side effects such as updating an input or showing a notification. Use reactive expressions for values needed by multiple outputs. isolate permits reading a reactive value without establishing a dependency; overuse can produce stale results.

```r
library(shiny)
ui <- fluidPage(sliderInput("x", "Value", 0, 10, 5), actionButton("reset", "Reset"), textOutput("result"))
server <- function(input, output, session) {
 observeEvent(input$reset, updateSliderInput(session, "x", value=5))
 output$result <- renderText(input$x)
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Probability calculator

For a normal random variable, pnorm computes the cumulative probability. The standardized cutoff is (x minus mean) divided by standard deviation. The graph and numerical output share a reactive expression so that both use the same parameters.

```r
library(shiny)
ui <- fluidPage(sliderInput("mu", "Mean", -3, 3, 0), sliderInput("sigma", "SD", .5, 3, 1), sliderInput("cut", "Cutoff", -6, 6, 1.96, step=.01), textOutput("prob"), plotOutput("curve"))
server <- function(input, output, session) {
 pars <- reactive({
  validate(need(is.finite(input$sigma) && input$sigma > 0, "SD must be positive."))
  list(mu=input$mu, sigma=input$sigma, cut=input$cut)
 })
 output$prob <- renderText({p <- pars(); sprintf("P(X <= %.2f) = %.4f", p$cut, pnorm(p$cut,p$mu,p$sigma))})
 output$curve <- renderPlot({
  p <- pars(); lo <- min(p$mu-4*p$sigma,p$cut); hi <- max(p$mu+4*p$sigma,p$cut)
  x <- seq(lo,hi,length.out=600); z <- seq(lo,p$cut,length.out=300)
  plot(x,dnorm(x,p$mu,p$sigma),type="n",xlab="x",ylab="Density",main="Normal distribution")
  polygon(c(lo,z,p$cut),c(0,dnorm(z,p$mu,p$sigma),0),col="lightblue",border=NA)
  lines(x,dnorm(x,p$mu,p$sigma),lwd=2); abline(v=p$cut,lty=2)
 })
}
shinyApp(ui, server)
```

### Investigate

Before running the example, predict its result. Run the code, compare your prediction with the observed result, and identify which lines control the behavior. Change one relevant parameter or input and record the effect.

## Guided laboratory

Use the final application in this chapter as your starting point. Save a separate copy as app.R. Add left-tail, right-tail and between-cutoff probabilities. Validate the ordering of cutoffs. Check the standard normal results at 0 and 1.96 against pnorm. Explain why the displayed finite graph cannot show the entire infinite tail. Record expected and observed behavior for each test.


## Extended worked investigation: Reactive invalidation

A reactive expression is lazy and cached until a dependency changes. An observer is appropriate for side effects. Changing an unrelated input should not invalidate a computation that does not read it.

```r
library(shiny)
server <- function(input, output, session) {
  doubled <- reactive(input$x * 2)
  output$value <- renderText(doubled())
}
testServer(server, { session$setInputs(x = 3); stopifnot(doubled() == 6) })
```

**Interpretation.** The test sets x to 3 and checks the computation independently of the browser.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the central idea of dependencies and invalidation in your own words. Identify a situation in which it is useful.

2. Modify Example 1 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

3. Explain the central idea of reactive values and state in your own words. Identify a situation in which it is useful.

4. Modify Example 2 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

5. Explain the central idea of event-driven computation in your own words. Identify a situation in which it is useful.

6. Modify Example 3 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

7. Explain the central idea of observers and side effects in your own words. Identify a situation in which it is useful.

8. Modify Example 4 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

9. Explain the central idea of probability calculator in your own words. Identify a situation in which it is useful.

10. Modify Example 5 to demonstrate a different input, result or behavior. Describe the change and provide a reproducible test.

## Independent project

**Interactive probability calculator.** Add left-tail, right-tail and between-cutoff probabilities. Validate the ordering of cutoffs. Check the standard normal results at 0 and 1.96 against pnorm. Explain why the displayed finite graph cannot show the entire infinite tail. Submit the application source, a README explaining how to run it, and a short test report.

## Assessment rubric

| Criterion | Points |
|---|---:|
| Correct functionality | 40 |
| Explanation and interpretation | 25 |
| Interface clarity | 20 |
| Testing and reproducibility | 15 |

## Troubleshooting

If an application fails to start, check package installation and syntax. If an output is blank, check matching identifiers and renderer types. Read the R console for errors; do not expose internal error details in a public application. Test valid, boundary and invalid inputs.

## Summary

This chapter developed the following skills: dependencies and invalidation; reactive values and state; event-driven computation; observers and side effects; probability calculator. The independent project integrates these skills into a complete application.

## Further reading

- [Shiny for R](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)


# Chapter 5 — Interactive Data Visualization

## Learning objectives

- Implement and explain mapping variables to visual properties.
- Implement and explain comparing groups.
- Implement and explain interactive graphics with plotly.
- Implement and explain brushing and linked summaries.
- Develop a exploratory data analysis platform with validated outputs.

## Motivating application

A research team wants to explore a synthetic dataset of 300 student records without repeatedly editing R scripts. The data contain study hours, sleep hours, stress scores, GPA and major. These are simulated observations, not actual student records. This chapter develops components of a exploratory data analysis platform. The applications are intended for learning, not individual assessment or clinical decisions.

## Preparation

Install the packages listed in the project README. Each example is a complete app.R file in its own directory with a copy of the dataset. Open the file in RStudio and choose Run App, or use `shiny::runApp()` with the directory path.

## Mapping variables to visual properties

A plot is a representation of data, not merely decoration. In ggplot2, aesthetics map columns to position, color or other visual properties. A mapping inside aes() varies with observations; a fixed color outside aes() does not. A Shiny selector returns a string, so use .data[[input$variable]] to refer to the selected column. Restrict choices to numeric columns when constructing histograms. The bin count changes the representation, not the observations. Compare several bin counts before making claims about modality.

### Worked example 5.1

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v", "Variable", c("SleepHours", "StudyHours", "StressScore", "GPA")), sliderInput("bins", "Bins", 5, 40, 15), plotOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlot({ggplot(wellness, aes(x=.data[[input$v]])) + geom_histogram(bins=input$bins, fill="steelblue", color="white") + theme_minimal()})
}
shinyApp(ui, server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is mapping variables to visual properties. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Change bins from 5 to 40 and explain why the apparent shape changes.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Comparing groups

Boxplots summarize medians, quartiles and potential outliers. They do not establish that observations beyond the whiskers are erroneous. Group sample sizes matter: a narrow box based on a small group is not necessarily reliable evidence of low variability. Overlay jittered points to reveal the underlying observations. Avoid interpreting group differences as causal effects.

### Worked example 5.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v", "Outcome", c("GPA", "StressScore", "SleepHours")), plotOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlot({ggplot(wellness, aes(x=Major,y=.data[[input$v]])) + geom_boxplot(outlier.shape=NA) + geom_jitter(width=.15,alpha=.25) + theme_minimal()})
}
shinyApp(ui, server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is comparing groups. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Compare the median and spread across majors; explain why this is descriptive only.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Interactive graphics with Plotly

Plotly adds hover information and zooming to a plot. The output and rendering functions must match: plotlyOutput() pairs with renderPlotly(). Tooltips should show meaningful values rather than confidential identifiers. Interactivity can improve exploration but cannot replace a clear axis label or an accessible text summary.

### Worked example 5.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
library(plotly)
ui <- fluidPage(selectInput("x", "Predictor", c("StudyHours", "SleepHours", "StressScore")), plotlyOutput("p"))
server <- function(input, output, session) {
 output$p <- renderPlotly({ggplotly(ggplot(wellness,aes(x=.data[[input$x]],y=GPA,color=Major))+geom_point()+theme_minimal())})
}
shinyApp(ui, server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is interactive graphics with plotly. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Hover over a point and identify the variables represented; zoom and reset the view.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Brushing and linked summaries

A brush is a rectangular selection on a plot. brushedPoints() returns the observations within that region. The selection is a subset, not a random sample, so its summary should not be generalized to the full population. Before a brush exists, explicitly choose whether to display all observations or none.

### Worked example 5.4

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(plotOutput("p",brush="region"), tableOutput("summary"))
server <- function(input, output, session) {
 output$p <- renderPlot(plot(wellness$StudyHours,wellness$GPA,xlab="Study hours",ylab="GPA",pch=19,col="steelblue"))
 selected <- reactive({if(is.null(input$region)) wellness else brushedPoints(wellness,input$region,xvar="StudyHours",yvar="GPA")})
 output$summary <- renderTable({d <- selected(); data.frame(n=nrow(d),mean_GPA=if(nrow(d)) mean(d$GPA) else NA_real_)})
}
shinyApp(ui, server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is brushing and linked summaries. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Brush a high-GPA region and compare its mean with the full dataset.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Guided laboratory

Run the four examples in order. For each, draw a dependency diagram from controls to outputs. Modify the final application to include a clear title, an explanation of the data source and a second output that answers a distinct research question. Test the initial state, a changed selection and a boundary condition. Record expected and observed results.


## Extended worked investigation: Visual comparison

Use consistent axes and units when comparing groups. Automatic axis rescaling can exaggerate differences. A scatterplot can reveal nonlinearity and outliers but cannot establish causation.

```r
plot(mtcars$wt, mtcars$mpg, xlab = "Weight (1000 lb)", ylab = "Miles per gallon")
```

**Interpretation.** The relationship is generally negative; vehicle weight alone does not establish a causal effect.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the purpose of mapping variables to visual properties and identify the relevant functions in Example 5.1.
2. Change bins from 5 to 40 and explain why the apparent shape changes. Document the result and explain it in your own words.
3. Explain the purpose of comparing groups and identify the relevant functions in Example 5.2.
4. Compare the median and spread across majors; explain why this is descriptive only. Document the result and explain it in your own words.
5. Explain the purpose of interactive graphics with plotly and identify the relevant functions in Example 5.3.
6. Hover over a point and identify the variables represented; zoom and reset the view. Document the result and explain it in your own words.
7. Explain the purpose of brushing and linked summaries and identify the relevant functions in Example 5.4.
8. Brush a high-GPA region and compare its mean with the full dataset. Document the result and explain it in your own words.
9. Identify a misleading interpretation that a user might make in the exploratory data analysis platform and revise the interface to discourage it.
10. Design a test for a boundary condition and describe the expected result.

## Independent project: Exploratory data analysis platform

Combine at least three techniques from this chapter into a standalone application. Include a README with setup instructions, a description of the data and a test table. Submit the complete source directory and a short interpretation of the results. Assess correctness (40%), usability (25%), reproducibility (20%) and interpretation (15%).

## Troubleshooting

If an output is blank, check that the UI identifier matches the server output name and that the rendering function matches the output container. Check the R console for errors. If a package is missing, install it before starting the app. If a data file is missing, run the app from its own directory.

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [ggplot2 documentation](https://ggplot2.tidyverse.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)
- [Quarto documentation](https://quarto.org/)


# Chapter 6 — Working with Data and Tables

## Learning objectives

- Implement and explain filtering data reactively.
- Implement and explain interactive tables.
- Implement and explain missing data and summaries.
- Implement and explain grouped summaries.
- Develop a research dataset explorer with validated outputs.

## Motivating application

A research team wants to explore a synthetic dataset of 300 student records without repeatedly editing R scripts. The data contain study hours, sleep hours, stress scores, GPA and major. These are simulated observations, not actual student records. This chapter develops components of a research dataset explorer. The applications are intended for learning, not individual assessment or clinical decisions.

## Preparation

Install the packages listed in the project README. Each example is a complete app.R file in its own directory with a copy of the dataset. Open the file in RStudio and choose Run App, or use `shiny::runApp()` with the directory path.

## Filtering data reactively

Filtering selects rows that satisfy conditions. Keep the original data immutable and derive a filtered dataset in a reactive expression. Multiple outputs can then share exactly the same subset. An empty selection is a legitimate state, not a software failure; handle it explicitly. In this example, an empty major selection produces zero rows.

### Worked example 6.1

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(checkboxGroupInput("major","Major",unique(wellness$Major),selected=unique(wellness$Major)), sliderInput("sleep","Sleep hours",3,10,c(3,10)),textOutput("n"),tableOutput("rows"))
server <- function(input,output,session){
 filtered <- reactive(subset(wellness, Major %in% input$major & SleepHours >= input$sleep[1] & SleepHours <= input$sleep[2]))
 output$n <- renderText(paste("Records:",nrow(filtered())))
 output$rows <- renderTable(head(filtered(),10))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is filtering data reactively. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Deselect all majors and confirm that the record count is zero.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Interactive tables

DT provides pagination, searching and sorting. These browser controls are not automatically the same as server-side analysis filters. Explain which records a summary uses. Display precision should not change the underlying values. Escape untrusted text and avoid inserting uploaded content as HTML.

### Worked example 6.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(DT)
ui <- fluidPage(DTOutput("tbl"))
server <- function(input,output,session){
 output$tbl <- renderDT(datatable(wellness,rownames=FALSE,escape=TRUE,filter="top",options=list(pageLength=10)))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is interactive tables. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Sort GPA and search for Biology; compare table filtering with the previous app.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Missing data and summaries

Missing values must be distinguished from zeros. mean(x, na.rm=TRUE) removes missing values, but an entirely missing column yields NaN. Report the number of available observations alongside each estimate. Missingness can introduce bias; removing incomplete records is not automatically justified.

### Worked example 6.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(selectInput("v","Variable",c("GPA","SleepHours","StressScore")),tableOutput("s"))
server <- function(input,output,session){
 output$s <- renderTable({x <- wellness[[input$v]]; x[1:5] <- NA; z <- x[!is.na(x)]; data.frame(total=length(x),available=length(z),missing=sum(is.na(x)),mean=if(length(z)) mean(z) else NA_real_,sd=if(length(z)>1) sd(z) else NA_real_)})
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is missing data and summaries. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Explain the difference between total and available sample sizes.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Grouped summaries

A grouped summary produces one row per category. Define the denominator before calculating percentages or means. A group average does not describe every individual in that group. In a dashboard, include group counts and retain units in column labels.

### Worked example 6.4

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(dplyr)
ui <- fluidPage(selectInput("v","Measure",c("GPA","SleepHours","StressScore")),tableOutput("s"))
server <- function(input,output,session){
 output$s <- renderTable(wellness |> group_by(Major) |> summarise(n=n(),average=mean(.data[[input$v]]),spread=sd(.data[[input$v]]),.groups="drop"))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is grouped summaries. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Check one group mean manually using a subset of the CSV.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Guided laboratory

Run the four examples in order. For each, draw a dependency diagram from controls to outputs. Modify the final application to include a clear title, an explanation of the data source and a second output that answers a distinct research question. Test the initial state, a changed selection and a boundary condition. Record expected and observed results.


## Extended worked investigation: Missingness and filtering

A filter defines the population represented by a result. Report the number of retained rows and the number of missing values. A zero-row result is not evidence of a zero mean.

```r
x <- c(2, NA, 8)
c(observed = sum(!is.na(x)), missing = sum(is.na(x)), mean = mean(x, na.rm = TRUE))
```

**Interpretation.** Two observed values, one missing value, mean 5.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the purpose of filtering data reactively and identify the relevant functions in Example 6.1.
2. Deselect all majors and confirm that the record count is zero. Document the result and explain it in your own words.
3. Explain the purpose of interactive tables and identify the relevant functions in Example 6.2.
4. Sort GPA and search for Biology; compare table filtering with the previous app. Document the result and explain it in your own words.
5. Explain the purpose of missing data and summaries and identify the relevant functions in Example 6.3.
6. Explain the difference between total and available sample sizes. Document the result and explain it in your own words.
7. Explain the purpose of grouped summaries and identify the relevant functions in Example 6.4.
8. Check one group mean manually using a subset of the CSV. Document the result and explain it in your own words.
9. Identify a misleading interpretation that a user might make in the research dataset explorer and revise the interface to discourage it.
10. Design a test for a boundary condition and describe the expected result.

## Independent project: Research dataset explorer

Combine at least three techniques from this chapter into a standalone application. Include a README with setup instructions, a description of the data and a test table. Submit the complete source directory and a short interpretation of the results. Assess correctness (40%), usability (25%), reproducibility (20%) and interpretation (15%).

## Troubleshooting

If an output is blank, check that the UI identifier matches the server output name and that the rendering function matches the output container. Check the R console for errors. If a package is missing, install it before starting the app. If a data file is missing, run the app from its own directory.

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [ggplot2 documentation](https://ggplot2.tidyverse.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)
- [Quarto documentation](https://quarto.org/)


# Chapter 7 — Designing Professional Dashboards

## Learning objectives

- Implement and explain responsive layouts with bslib.
- Implement and explain value boxes and meaningful metrics.
- Implement and explain navigation and visual hierarchy.
- Implement and explain integrated dashboard.
- Develop a student wellness analytics dashboard with validated outputs.

## Motivating application

A research team wants to explore a synthetic dataset of 300 student records without repeatedly editing R scripts. The data contain study hours, sleep hours, stress scores, GPA and major. These are simulated observations, not actual student records. This chapter develops components of a student wellness analytics dashboard. The applications are intended for learning, not individual assessment or clinical decisions.

## Preparation

Install the packages listed in the project README. Each example is a complete app.R file in its own directory with a copy of the dataset. Open the file in RStudio and choose Run App, or use `shiny::runApp()` with the directory path.

## Responsive layouts with bslib

A dashboard organizes information around questions. A sidebar is useful for global filters; cards group related outputs. Responsive layouts adapt to screen width. Begin with the smallest useful interface, then add features only when they support a user task. Avoid assuming that a desktop layout will remain readable on a phone.

### Worked example 7.1

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_sidebar(title="Wellness overview",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),card(card_header("GPA distribution"),plotOutput("p")))
server <- function(input,output,session){
 output$p <- renderPlot({d <- if(input$major=="All") wellness else subset(wellness,Major==input$major); hist(d$GPA,main="",xlab="GPA",col="steelblue")})
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is responsive layouts with bslib. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Resize the browser and check that the plot and controls remain usable.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Value boxes and meaningful metrics

A value box highlights a metric, but its label and denominator are essential. A mean GPA should not be mistaken for a percentage or a measure of clinical quality. Display units and avoid using color alone to convey meaning. Use a common reactive subset for every metric.

### Worked example 7.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_sidebar(title="Wellness metrics",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),layout_columns(value_box("Records",textOutput("n")),value_box("Mean GPA",textOutput("gpa")),value_box("Mean sleep (hours)",textOutput("sleep"))))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$n <- renderText(nrow(d())); output$gpa <- renderText(sprintf("%.2f",mean(d()$GPA))); output$sleep <- renderText(sprintf("%.1f",mean(d()$SleepHours)))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is value boxes and meaningful metrics. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Verify that all three metrics update for the same major.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Navigation and visual hierarchy

Navigation separates tasks such as overview, exploration and documentation. Use meaningful labels rather than generic tab numbers. Put the most important information first. Provide a description of data provenance, limitations and intended use so that a dashboard does not invite unsupported interpretations.

### Worked example 7.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
ui <- page_navbar(title="Student wellness",nav_panel("Overview",card(tableOutput("s"))),nav_panel("Explore",card(plotOutput("p"))),nav_panel("About",p("Synthetic teaching data; not evidence about actual students.")))
server <- function(input,output,session){
 output$s <- renderTable(data.frame(records=nrow(wellness),mean_GPA=mean(wellness$GPA)))
 output$p <- renderPlot(plot(wellness$SleepHours,wellness$StressScore,xlab="Sleep hours",ylab="Stress score",pch=19))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is navigation and visual hierarchy. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Ask a peer to locate the data provenance without assistance.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Integrated dashboard

A dashboard should keep filters, counts, plots and tables consistent. Use reactive expressions as the single source of truth. Provide readable labels, a data summary and a clear indication that these observations are synthetic. The app below is a starting point for the chapter project, not a validated student monitoring system.

### Worked example 7.4

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(bslib)
library(ggplot2)
library(DT)
ui <- page_sidebar(title="Student wellness dashboard",sidebar=sidebar(selectInput("major","Major",c("All",unique(wellness$Major)))),value_box("Records",textOutput("n")),layout_columns(card(card_header("Study and GPA"),plotOutput("p")),card(card_header("Records"),DTOutput("t"))),p("Synthetic data for education only."))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$n <- renderText(nrow(d()))
 output$p <- renderPlot(ggplot(d(),aes(StudyHours,GPA))+geom_point(alpha=.5)+theme_minimal())
 output$t <- renderDT(datatable(d(),rownames=FALSE,options=list(pageLength=5)))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is integrated dashboard. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Compare the record count with the table before and after filtering.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Guided laboratory

Run the four examples in order. For each, draw a dependency diagram from controls to outputs. Modify the final application to include a clear title, an explanation of the data source and a second output that answers a distinct research question. Test the initial state, a changed selection and a boundary condition. Record expected and observed results.


## Extended worked investigation: Dashboard metrics

A value box needs a denominator, units and a time or filter context. A large number without context can mislead. Ensure all cards update from the same filtered data.

```r
d <- mtcars[mtcars$cyl == 4, ]
c(n = nrow(d), mean_mpg = mean(d$mpg))
```

**Interpretation.** There are 11 four-cylinder cars; mean fuel economy is about 26.66 mpg.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the purpose of responsive layouts with bslib and identify the relevant functions in Example 7.1.
2. Resize the browser and check that the plot and controls remain usable. Document the result and explain it in your own words.
3. Explain the purpose of value boxes and meaningful metrics and identify the relevant functions in Example 7.2.
4. Verify that all three metrics update for the same major. Document the result and explain it in your own words.
5. Explain the purpose of navigation and visual hierarchy and identify the relevant functions in Example 7.3.
6. Ask a peer to locate the data provenance without assistance. Document the result and explain it in your own words.
7. Explain the purpose of integrated dashboard and identify the relevant functions in Example 7.4.
8. Compare the record count with the table before and after filtering. Document the result and explain it in your own words.
9. Identify a misleading interpretation that a user might make in the student wellness analytics dashboard and revise the interface to discourage it.
10. Design a test for a boundary condition and describe the expected result.

## Independent project: Student wellness analytics dashboard

Combine at least three techniques from this chapter into a standalone application. Include a README with setup instructions, a description of the data and a test table. Submit the complete source directory and a short interpretation of the results. Assess correctness (40%), usability (25%), reproducibility (20%) and interpretation (15%).

## Troubleshooting

If an output is blank, check that the UI identifier matches the server output name and that the rendering function matches the output container. Check the R console for errors. If a package is missing, install it before starting the app. If a data file is missing, run the app from its own directory.

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [ggplot2 documentation](https://ggplot2.tidyverse.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)
- [Quarto documentation](https://quarto.org/)


# Chapter 8 — File Management and Dynamic Reporting

## Learning objectives

- Implement and explain uploading and validating csv files.
- Implement and explain downloading filtered results.
- Implement and explain exporting a reproducible figure.
- Implement and explain parameterized quarto reporting.
- Develop a automated statistical report generator with validated outputs.

## Motivating application

A research team wants to explore a synthetic dataset of 300 student records without repeatedly editing R scripts. The data contain study hours, sleep hours, stress scores, GPA and major. These are simulated observations, not actual student records. This chapter develops components of a automated statistical report generator. The applications are intended for learning, not individual assessment or clinical decisions.

## Preparation

Install the packages listed in the project README. Each example is a complete app.R file in its own directory with a copy of the dataset. Open the file in RStudio and choose Run App, or use `shiny::runApp()` with the directory path.

## Uploading and validating CSV files

fileInput() supplies metadata and a temporary server-side path. The filename and MIME type are not reliable proof of content. Read the file defensively, validate required columns and limit the size. Never execute uploaded code. The following app accepts a numeric GPA column and rejects missing, nonfinite or out-of-range values.

### Worked example 8.1

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(fileInput("file","Upload CSV",accept=".csv"),tableOutput("preview"))
server <- function(input,output,session){
 d <- reactive({req(input$file); validate(need(input$file$size<=2e6,"File exceeds 2 MB")); x <- tryCatch(read.csv(input$file$datapath),error=function(e) NULL); validate(need(!is.null(x),"Cannot read CSV")); validate(need("GPA" %in% names(x),"GPA column required")); validate(need(is.numeric(x$GPA)&&nrow(x)>0&&all(is.finite(x$GPA)&x$GPA>=0&x$GPA<=4),"GPA must contain numbers from 0 to 4")); x})
 output$preview <- renderTable(head(d(),10))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is uploading and validating csv files. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Upload the supplied CSV, then try a CSV with a missing GPA column.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Downloading filtered results

downloadHandler() receives a path where the app must write the result. Use a reactive subset to keep the exported data consistent with the interface. Do not assume that a download is authorized merely because data are visible to a user. This example exports only synthetic records.

### Worked example 8.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(selectInput("major","Major",c("All",unique(wellness$Major))),tableOutput("preview"),downloadButton("csv","Download CSV"))
server <- function(input,output,session){
 d <- reactive(if(input$major=="All") wellness else subset(wellness,Major==input$major))
 output$preview <- renderTable(head(d()))
 output$csv <- downloadHandler(filename=function() "wellness-subset.csv",content=function(file) write.csv(d(),file,row.names=FALSE))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is downloading filtered results. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Download a subset and verify its row count and major values.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Exporting a reproducible figure

A downloadable figure should match the selected variable and filtering rules. Explicitly specify the dimensions and resolution rather than relying on the browser screenshot. The graphics device is managed by ggsave(). Include labels and units in the figure itself.

### Worked example 8.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(ggplot2)
ui <- fluidPage(selectInput("v","Variable",c("GPA","SleepHours","StressScore")),plotOutput("p"),downloadButton("png","Download figure"))
server <- function(input,output,session){
 p <- reactive(ggplot(wellness,aes(x=.data[[input$v]]))+geom_histogram(bins=15,fill="steelblue",color="white")+theme_minimal())
 output$p <- renderPlot(p())
 output$png <- downloadHandler(filename=function() "histogram.png",content=function(file) ggsave(file,plot=p(),device="png",width=7,height=4,dpi=300))
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is exporting a reproducible figure. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Download the image and verify that it represents the selected variable.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Parameterized Quarto reporting

A parameterized report separates the report template from the data selected by the user. Rendering requires Quarto and an R execution environment on the host. Use a unique temporary directory per download, copy a trusted template, and pass a path to a CSV containing only the selected records. Clean up temporary files after rendering. Do not allow users to upload executable report templates. This app requires the accompanying report.qmd and the quarto R package.

### Worked example 8.4

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
library(quarto)
ui <- fluidPage(selectInput("major","Major",c("All",unique(wellness$Major))),downloadButton("report","Download HTML report"))
server <- function(input,output,session){
 output$report <- downloadHandler(filename=function() "wellness-report.html",contentType="text/html",content=function(file){
  d <- if(input$major=="All") wellness else subset(wellness,Major==input$major)
  folder <- tempfile("report-"); dir.create(folder); on.exit(unlink(folder,recursive=TRUE),add=TRUE)
  stopifnot(file.copy("report.qmd",folder)); csv <- file.path(folder,"subset.csv"); write.csv(d,csv,row.names=FALSE)
  quarto_render(file.path(folder,"report.qmd"),output_file="report.html",execute_params=list(data_file=csv),quiet=TRUE)
  stopifnot(file.copy(file.path(folder,"report.html"),file,overwrite=TRUE))
 })
}
shinyApp(ui,server)
```

### Reading the code

The user interface declares controls and output containers. The server function connects those containers to computations. The input identifiers are strings in the interface and are accessed through `input` in the server. In this example, the central task is parameterized quarto reporting. Identify the reactive reads and trace which outputs depend on them. Code outside the server is loaded once per R process; do not modify shared data in response to individual sessions.

### Investigation

Render two reports for different majors and compare their sample sizes.

Record the initial state, the change you made and the observed result. Explain whether the change affects the data, its representation, or both.

## Guided laboratory

Run the four examples in order. For each, draw a dependency diagram from controls to outputs. Modify the final application to include a clear title, an explanation of the data source and a second output that answers a distinct research question. Test the initial state, a changed selection and a boundary condition. Record expected and observed results.


## Extended worked investigation: File validation

An uploaded filename is not proof of file type or schema. Parse cautiously, limit size, validate column names and numeric types, and never execute uploaded content.

```r
check_data <- function(d) {
  stopifnot("score" %in% names(d), is.numeric(d$score))
  d
}
check_data(data.frame(score = c(1, 2)))
```

**Interpretation.** The valid data frame passes; a character score column fails.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain the purpose of uploading and validating csv files and identify the relevant functions in Example 8.1.
2. Upload the supplied CSV, then try a CSV with a missing GPA column. Document the result and explain it in your own words.
3. Explain the purpose of downloading filtered results and identify the relevant functions in Example 8.2.
4. Download a subset and verify its row count and major values. Document the result and explain it in your own words.
5. Explain the purpose of exporting a reproducible figure and identify the relevant functions in Example 8.3.
6. Download the image and verify that it represents the selected variable. Document the result and explain it in your own words.
7. Explain the purpose of parameterized quarto reporting and identify the relevant functions in Example 8.4.
8. Render two reports for different majors and compare their sample sizes. Document the result and explain it in your own words.
9. Identify a misleading interpretation that a user might make in the automated statistical report generator and revise the interface to discourage it.
10. Design a test for a boundary condition and describe the expected result.

## Independent project: Automated statistical report generator

Combine at least three techniques from this chapter into a standalone application. Include a README with setup instructions, a description of the data and a test table. Submit the complete source directory and a short interpretation of the results. Assess correctness (40%), usability (25%), reproducibility (20%) and interpretation (15%).

## Troubleshooting

If an output is blank, check that the UI identifier matches the server output name and that the rendering function matches the output container. Check the R console for errors. If a package is missing, install it before starting the app. If a data file is missing, run the app from its own directory.

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [ggplot2 documentation](https://ggplot2.tidyverse.org/)
- [bslib documentation](https://rstudio.github.io/bslib/)
- [Quarto documentation](https://quarto.org/)


# Chapter 9 — Statistical Simulation and Probability

## Learning objectives

- Explain and implement normal probability in a reactive application.
- Explain and implement binomial probabilities in a reactive application.
- Explain and implement sampling distribution in a reactive application.
- Explain and implement monte carlo estimation in a reactive application.
- Evaluate assumptions and communicate limitations.

## Motivating application

A statistics instructor wants students to distinguish the distribution of observations from the distribution of a statistic.

This chapter covers Probability models, independent sampling, Monte Carlo error, and the central limit theorem. All data are synthetic or simulated; results are instructional, not clinical or individual recommendations.

## Preparation

Install `shiny` and, for Chapter 12, `survival` and `metafor`. Run each example using `shiny::runApp("apps/ch09-example01")` from the project root, replacing the example number as needed.

## Normal probability

A density is not a probability at a point. Integrate the density over an interval; pnorm computes the cumulative area. The shaded region is truncated at five standard deviations for display only.

### Worked example 9.1

```r
library(shiny)
ui <- fluidPage(titlePanel("Normal probability"), sidebarLayout(sidebarPanel(sliderInput("mu","Mean",-3,3,0), sliderInput("s","SD",0.5,3,1), sliderInput("q","Cutoff",-6,6,1.96,step=.01)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    x <- seq(input$mu-5*input$s,input$mu+5*input$s,length.out=500); y <- dnorm(x,input$mu,input$s); plot(x,y,type="l",xlab="Value",ylab="Density"); i <- x<=input$q; if(any(i)) polygon(c(x[i],rev(x[i])),c(y[i],rep(0,sum(i))),col="lightblue",border=NA); lines(x,y); title(sprintf("P(X <= cutoff) = %.4f",pnorm(input$q,input$mu,input$s)))
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for normal probability. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Set the mean to 1 and SD to 1; compare the probability at 1.96 with the standard normal result. Record the inputs, observed output and a statistical explanation.

## Binomial probabilities

The binomial model assumes a fixed number of independent trials with a common success probability. Unlike a density, each bar is a point probability.

### Worked example 9.2

```r
library(shiny)
ui <- fluidPage(titlePanel("Binomial probabilities"), sidebarLayout(sidebarPanel(sliderInput("n","Trials",1,100,20), sliderInput("p","Success probability",0,1,.3,step=.01)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    k <- 0:input$n; plot(k,dbinom(k,input$n,input$p),type="h",lwd=3,xlab="Successes",ylab="Probability")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for binomial probabilities. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare p=.1 and p=.5 at n=20. Record the inputs, observed output and a statistical explanation.

## Sampling distribution

The central limit theorem concerns standardized sample means, not the shape of the original population. All three populations here have mean one; their variances differ. Repeated samples must be independent.

### Worked example 9.3

```r
library(shiny)
ui <- fluidPage(titlePanel("Sampling distribution"), sidebarLayout(sidebarPanel(sliderInput("n","Sample size",1,100,30), selectInput("pop","Population",c("Exponential","Uniform","Normal")), actionButton("go","Simulate")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  sims <- eventReactive(input$go, { n <- input$n; replicate(1000, mean(switch(input$pop, Exponential=rexp(n), Uniform=runif(n,0,2), Normal=rnorm(n,1,1)))) }, ignoreNULL=FALSE)
  output$p <- renderPlot({
    m <- sims(); hist(m,breaks=25,col="lightblue",main="1000 sample means",xlab="Sample mean"); abline(v=1,col="red",lwd=2)
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for sampling distribution. The output identifier `p` connects the plot container to `renderPlot()`. The event-reactive expression stores a simulation until the button is pressed again; changing the controls alone does not resample. 

### Investigation

Compare n=1, 10 and 100 for the exponential population. Record the inputs, observed output and a statistical explanation.

## Monte Carlo estimation

The mean of independent indicators estimates an event probability. Its Monte Carlo standard error is sqrt(p(1-p)/B), where B is the number of replications. More simulations reduce random error, not model bias.

### Worked example 9.4

```r
library(shiny)
ui <- fluidPage(titlePanel("Monte Carlo estimation"), sidebarLayout(sidebarPanel(sliderInput("n","Simulations",100,10000,1000,step=100), actionButton("go","Resample")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  sims <- eventReactive(input$go, rnorm(input$n)<=1, ignoreNULL=FALSE)
  output$p <- renderPlot({
    z <- sims(); plot(seq_along(z),cumsum(z)/seq_along(z),type="l",ylim=c(0,1),xlab="Replications",ylab="Estimated probability"); abline(h=pnorm(1),col="red")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for monte carlo estimation. The output identifier `p` connects the plot container to `renderPlot()`. The event-reactive expression stores a simulation until the button is pressed again; changing the controls alone does not resample. 

### Investigation

Repeat the simulation and compare the estimates at B=100 and B=10000. Record the inputs, observed output and a statistical explanation.

## Guided laboratory

Run all four applications. For each, record a baseline, change one input, and explain the output using the statistical assumptions discussed above. Reproduce one result independently in an R script. Test an extreme valid input and document any warning.


## Extended worked investigation: Simulation accuracy

Monte Carlo estimates fluctuate. For independent Bernoulli trials the estimated standard error is approximately sqrt(p(1-p)/B). Increasing B by four roughly halves simulation error.

```r
set.seed(42)
z <- rnorm(10000)
p <- mean(z <= 1.96)
c(estimate = p, exact = pnorm(1.96), mcse = sqrt(p*(1-p)/length(z)))
```

**Interpretation.** The estimate should be close to 0.975, not necessarily identical.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Set the mean to 1 and SD to 1; compare the probability at 1.96 with the standard normal result.
2. Identify an assumption of normal probability and describe a situation in which it fails.
3. Compare p=.1 and p=.5 at n=20.
4. Identify an assumption of binomial probabilities and describe a situation in which it fails.
5. Compare n=1, 10 and 100 for the exponential population.
6. Identify an assumption of sampling distribution and describe a situation in which it fails.
7. Repeat the simulation and compare the estimates at B=100 and B=10000.
8. Identify an assumption of monte carlo estimation and describe a situation in which it fails.
9. Add a text output explaining the numerical result of one application.
10. Design a validation test for an invalid or extreme input.

## Chapter project

Combine at least three of the worked examples into a tabbed application. Add explanatory text, input validation, and a reproducible example. Submit the app source, a README, and a short interpretation of results.

Assessment: statistical correctness (40%), reactive implementation (30%), usability (20%), documentation (10%).

## Further reading

- [Mastering Shiny](https://mastering-shiny.org/)
- [R statistical functions](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/00Index.html)
- [Shiny documentation](https://shiny.posit.co/r/)


## Interactive investigation

Download the application source (`ch09-example01.zip`, in companion source package). Run `shiny::runApp("apps/ch09-example01")` from the project root. How does changing the standard deviation affect the probability below a fixed cutoff?

Record three settings, the resulting output, and an explanation. The optional browser build can be generated using `scripts/export-browser.R`.


# Chapter 10 — Interactive Statistical Inference

## Learning objectives

- Explain and implement known-sd confidence interval in a reactive application.
- Explain and implement one-sample t test in a reactive application.
- Explain and implement one-way anova in a reactive application.
- Explain and implement power planning in a reactive application.
- Evaluate assumptions and communicate limitations.

## Motivating application

A researcher wants to examine how sample size and variability affect uncertainty before interpreting study findings.

This chapter covers Confidence intervals, tests, assumptions, effect sizes and power. All data are synthetic or simulated; results are instructional, not clinical or individual recommendations.

## Preparation

Install `shiny` and, for Chapter 12, `survival` and `metafor`. Run each example using `shiny::runApp("apps/ch10-example01")` from the project root, replacing the example number as needed.

## Known-SD confidence interval

A confidence procedure has a long-run coverage rate under its assumptions. This z interval requires known population SD and a normal sampling distribution or adequate approximation. It is not a posterior probability.

### Worked example 10.1

```r
library(shiny)
ui <- fluidPage(titlePanel("Known-SD confidence interval"), sidebarLayout(sidebarPanel(numericInput("m","Sample mean",50), numericInput("s","Population SD",12,min=.01), numericInput("n","Sample size",36,min=1,step=1), selectInput("cl","Confidence",c(.90,.95,.99),selected=.95)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(is.finite(input$m),input$s>0,input$n>=1,input$n==floor(input$n)); e <- qnorm((1+as.numeric(input$cl))/2)*input$s/sqrt(input$n); plot(c(input$m-e,input$m+e),c(1,1),type="b",pch=19,yaxt="n",ylab="",xlab="Mean",main="Known-SD z interval"); points(input$m,1,pch=19,col="red")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for known-sd confidence interval. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Double n and compare the margin of error. Record the inputs, observed output and a statistical explanation.

## One-sample t test

The t statistic standardizes the difference from the null using the estimated standard error. Choose the alternative before inspecting results. Independence is a design assumption, not something a histogram establishes.

### Worked example 10.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("One-sample t test"), sidebarLayout(sidebarPanel(numericInput("m","Null mean",7), selectInput("alt","Alternative",c("two.sided","less","greater"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    x <- wellness$SleepHours; t <- t.test(x,mu=input$m,alternative=input$alt); hist(x,col="lightblue",main=sprintf("t = %.3f; p = %.4g",t$statistic,t$p.value),xlab="Sleep hours"); abline(v=input$m,col="red")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for one-sample t test. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare the two-sided and greater alternatives at a null mean of 7. Record the inputs, observed output and a statistical explanation.

## One-way ANOVA

ANOVA tests equality of population means, not equality of every pair. Classical inference assumes independent errors, common variance and approximately normal residuals. A significant omnibus test requires follow-up comparisons with multiplicity control.

### Worked example 10.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("One-way ANOVA"), sidebarLayout(sidebarPanel(selectInput("v","Outcome",c("SleepHours","StressScore","GPA"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(y=wellness[[input$v]],g=factor(wellness$Major)); fit <- aov(y~g,data=d); boxplot(y~g,data=d,las=2,col="lightblue",ylab=input$v,main=sprintf("ANOVA p = %.4g",summary(fit)[[1]][1,"Pr(>F)"]))
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for one-way anova. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare outcomes and explain why a small p-value is not a measure of practical importance. Record the inputs, observed output and a statistical explanation.

## Power planning

Power is the probability of rejecting the null under a specified alternative. This calculation assumes independent equal-sized groups, common SD and a two-sided test at alpha .05.

### Worked example 10.4

```r
library(shiny)
ui <- fluidPage(titlePanel("Power planning"), sidebarLayout(sidebarPanel(sliderInput("d","Standardized difference",.1,1.5,.5,step=.1), sliderInput("n","Maximum sample size per group",10,200,100)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    n <- 2:input$n; pow <- sapply(n,function(k) power.t.test(n=k,delta=input$d,sd=1,type="two.sample",strict=TRUE)$power); plot(n,pow,type="l",ylim=c(0,1),xlab="Sample size per group",ylab="Power"); abline(h=.8,lty=2)
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for power planning. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare the required sample sizes for standardized differences .3 and .8. Record the inputs, observed output and a statistical explanation.

## Guided laboratory

Run all four applications. For each, record a baseline, change one input, and explain the output using the statistical assumptions discussed above. Reproduce one result independently in an R script. Test an extreme valid input and document any warning.


## Extended worked investigation: Inference and assumptions

A confidence interval describes a procedure with long-run coverage, not a probability that a fixed parameter lies in an observed interval. A one-sample t procedure assumes independent observations and approximate normality for small samples.

```r
x <- c(38, 40, 42, 44, 46)
t.test(x, mu = 40)
```

**Interpretation.** The mean is 42; the two-sided test does not reject at 0.05.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Double n and compare the margin of error.
2. Identify an assumption of known-sd confidence interval and describe a situation in which it fails.
3. Compare the two-sided and greater alternatives at a null mean of 7.
4. Identify an assumption of one-sample t test and describe a situation in which it fails.
5. Compare outcomes and explain why a small p-value is not a measure of practical importance.
6. Identify an assumption of one-way anova and describe a situation in which it fails.
7. Compare the required sample sizes for standardized differences .3 and .8.
8. Identify an assumption of power planning and describe a situation in which it fails.
9. Add a text output explaining the numerical result of one application.
10. Design a validation test for an invalid or extreme input.

## Chapter project

Combine at least three of the worked examples into a tabbed application. Add explanatory text, input validation, and a reproducible example. Submit the app source, a README, and a short interpretation of results.

Assessment: statistical correctness (40%), reactive implementation (30%), usability (20%), documentation (10%).

## Further reading

- [Mastering Shiny](https://mastering-shiny.org/)
- [R statistical functions](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/00Index.html)
- [Shiny documentation](https://shiny.posit.co/r/)


## Interactive investigation

Download the application source (`capstone-statistics.zip`, in companion source package). Run `shiny::runApp("apps/capstone-statistics")` from the project root. Compare empirical coverage with 95% and explain Monte Carlo variability.

Record three settings, the resulting output, and an explanation. The optional browser build can be generated using `scripts/export-browser.R`.


# Chapter 11 — Regression and Predictive Modeling

## Learning objectives

- Explain and implement simple linear regression in a reactive application.
- Explain and implement multiple regression diagnostics in a reactive application.
- Explain and implement logistic regression in a reactive application.
- Explain and implement holdout prediction in a reactive application.
- Evaluate assumptions and communicate limitations.

## Motivating application

An education researcher wants to explore associations between study habits and academic performance without confusing prediction with causation.

This chapter covers Linear models, diagnostics, logistic models and out-of-sample evaluation. All data are synthetic or simulated; results are instructional, not clinical or individual recommendations.

## Preparation

Install `shiny` and, for Chapter 12, `survival` and `metafor`. Run each example using `shiny::runApp("apps/ch11-example01")` from the project root, replacing the example number as needed.

## Simple linear regression

The slope is the estimated change in mean response per unit increase in the predictor. R-squared describes in-sample variation explained, not causality or external accuracy.

### Worked example 11.1

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Simple linear regression"), sidebarLayout(sidebarPanel(selectInput("x","Predictor",c("StudyHours","SleepHours","StressScore"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(x=wellness[[input$x]],y=wellness$GPA); fit <- lm(y~x,d); plot(d$x,d$y,xlab=input$x,ylab="GPA",pch=19,col="steelblue"); abline(fit,col="red",lwd=2); title(sprintf("Slope %.3f; R-squared %.3f",coef(fit)[2],summary(fit)$r.squared))
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for simple linear regression. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare slopes across predictors and explain why units matter. Record the inputs, observed output and a statistical explanation.

## Multiple regression diagnostics

A partial coefficient describes an association holding other included predictors fixed. Residual plots can reveal nonlinearity and unequal variance but cannot establish independence or absence of confounding.

### Worked example 11.2

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Multiple regression diagnostics"), sidebarLayout(sidebarPanel(checkboxGroupInput("x","Predictors",c("StudyHours","SleepHours","StressScore"),selected=c("StudyHours","SleepHours"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(length(input$x)>0); fit <- lm(reformulate(input$x,response="GPA"),data=wellness); plot(fitted(fit),resid(fit),pch=19,col="steelblue",xlab="Fitted GPA",ylab="Residual"); abline(h=0,lty=2)
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for multiple regression diagnostics. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Add stress score and compare residual patterns. Record the inputs, observed output and a statistical explanation.

## Logistic regression

Logistic regression models log odds as a linear function of predictors. Exponentiating a coefficient gives an odds ratio, not a risk ratio. The threshold here is illustrative and should not be used to classify real students.

### Worked example 11.3

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Logistic regression"), sidebarLayout(sidebarPanel(selectInput("x","Predictor",c("StudyHours","SleepHours","StressScore"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    d <- data.frame(x=wellness[[input$x]],y=as.integer(wellness$GPA>=3)); fit <- glm(y~x,data=d,family=binomial()); grid <- data.frame(x=seq(min(d$x),max(d$x),length.out=100)); plot(d$x,jitter(d$y,amount=.025),ylim=c(-.05,1.05),xlab=input$x,ylab="Probability of GPA >= 3",col="gray"); lines(grid$x,predict(fit,grid,type="response"),col="blue",lwd=3)
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for logistic regression. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare probability curves for sleep and stress. Record the inputs, observed output and a statistical explanation.

## Holdout prediction

Evaluate predictions on data not used to fit the model. Repeatedly choosing predictors based on the same holdout compromises its independence; use validation or cross-validation for tuning.

### Worked example 11.4

```r
library(shiny)
wellness <- read.csv("student-wellness.csv")
ui <- fluidPage(titlePanel("Holdout prediction"), sidebarLayout(sidebarPanel(sliderInput("seed","Split seed",1,100,42), checkboxGroupInput("x","Predictors",c("StudyHours","SleepHours","StressScore"),selected="StudyHours")), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    req(length(input$x)>0); set.seed(input$seed); train <- sample(seq_len(nrow(wellness)),floor(.7*nrow(wellness))); fit <- lm(reformulate(input$x,response="GPA"),wellness[train,]); test <- wellness[-train,]; pred <- predict(fit,test); plot(test$GPA,pred,xlab="Observed GPA",ylab="Predicted GPA",main=sprintf("Holdout RMSE %.3f",sqrt(mean((test$GPA-pred)^2)))); abline(0,1,col="red")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for holdout prediction. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare different seeds without selecting the best-looking split. Record the inputs, observed output and a statistical explanation.

## Guided laboratory

Run all four applications. For each, record a baseline, change one input, and explain the output using the statistical assumptions discussed above. Reproduce one result independently in an R script. Test an extreme valid input and document any warning.


## Extended worked investigation: Prediction versus explanation

A fitted relationship is not automatically a useful predictor. Evaluate on held-out observations, and perform preprocessing using training data only. Residual patterns can reveal model misspecification.

```r
fit <- lm(mpg ~ wt, data = mtcars)
plot(fitted(fit), resid(fit)); abline(h = 0, lty = 2)
```

**Interpretation.** Inspect curvature and spread; in-sample residuals are not independent test errors.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Compare slopes across predictors and explain why units matter.
2. Identify an assumption of simple linear regression and describe a situation in which it fails.
3. Add stress score and compare residual patterns.
4. Identify an assumption of multiple regression diagnostics and describe a situation in which it fails.
5. Compare probability curves for sleep and stress.
6. Identify an assumption of logistic regression and describe a situation in which it fails.
7. Compare different seeds without selecting the best-looking split.
8. Identify an assumption of holdout prediction and describe a situation in which it fails.
9. Add a text output explaining the numerical result of one application.
10. Design a validation test for an invalid or extreme input.

## Chapter project

Combine at least three of the worked examples into a tabbed application. Add explanatory text, input validation, and a reproducible example. Submit the app source, a README, and a short interpretation of results.

Assessment: statistical correctness (40%), reactive implementation (30%), usability (20%), documentation (10%).

## Further reading

- [Mastering Shiny](https://mastering-shiny.org/)
- [R statistical functions](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/00Index.html)
- [Shiny documentation](https://shiny.posit.co/r/)


# Chapter 12 — Healthcare and Biomedical Research

## Learning objectives

- Explain and implement risk comparison in a reactive application.
- Explain and implement kaplan–meier curves in a reactive application.
- Explain and implement cox proportional hazards in a reactive application.
- Explain and implement meta-analysis forest plot in a reactive application.
- Evaluate assumptions and communicate limitations.

## Motivating application

A biomedical research group needs exploratory tools that communicate uncertainty without exposing identifiable records or offering clinical recommendations.

This chapter covers Epidemiological measures, survival analysis, Cox models and meta-analysis. All data are synthetic or simulated; results are instructional, not clinical or individual recommendations.

## Preparation

Install `shiny` and, for Chapter 12, `survival` and `metafor`. Run each example using `shiny::runApp("apps/ch12-example01")` from the project root, replacing the example number as needed.

## Risk comparison

Risk ratios compare probabilities; risk differences quantify absolute change. Neither establishes causation in observational studies. This example restricts event counts to positive values to avoid undefined ratios.

### Worked example 12.1

```r
library(shiny)
ui <- fluidPage(titlePanel("Risk comparison"), sidebarLayout(sidebarPanel(numericInput("a","Exposed events",20,min=1), numericInput("b","Exposed total",100,min=1), numericInput("c","Unexposed events",10,min=1), numericInput("d","Unexposed total",100,min=1)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    v <- c(input$a,input$b,input$c,input$d); req(all(is.finite(v)),all(v==floor(v)),all(v>0),input$a<=input$b,input$c<=input$d); r <- c(input$a/input$b,input$c/input$d); barplot(r,names.arg=c("Exposed","Unexposed"),ylim=c(0,1),col="steelblue",ylab="Risk",main=sprintf("Risk ratio %.2f; difference %.2f",r[1]/r[2],r[1]-r[2]))
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for risk comparison. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare 20 versus 10 events with equal and unequal denominators. Record the inputs, observed output and a statistical explanation.

## Kaplan–Meier curves

Right censoring indicates that the event time is only known to exceed observed follow-up. Kaplan–Meier estimates survival under independent censoring; tick marks identify censored observations.

### Worked example 12.2

```r
library(shiny)
library(survival)
patients <- read.csv("patients.csv")
patients$group <- factor(patients$group)
ui <- fluidPage(titlePanel("Kaplan–Meier curves"), sidebarLayout(sidebarPanel(checkboxInput("group","Stratify by group",TRUE)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- if(input$group) survfit(Surv(time,status)~group,data=patients) else survfit(Surv(time,status)~1,data=patients); plot(fit,mark.time=TRUE,col=c("steelblue","darkorange"),xlab="Months",ylab="Estimated survival",conf.int=TRUE); if(input$group) legend("topright",legend=levels(patients$group),col=c("steelblue","darkorange"),lty=1,bty="n")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for kaplan–meier curves. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare pooled and group-specific curves. Record the inputs, observed output and a statistical explanation.

## Cox proportional hazards

A hazard ratio compares instantaneous event rates among individuals still at risk. The proportional hazards assumption should be evaluated, for example with cox.zph; a hazard ratio is not a ratio of survival probabilities.

### Worked example 12.3

```r
library(shiny)
library(survival)
patients <- read.csv("patients.csv")
patients$group <- factor(patients$group)
ui <- fluidPage(titlePanel("Cox proportional hazards"), sidebarLayout(sidebarPanel(checkboxInput("age","Adjust for age",TRUE)), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- coxph(if(input$age) Surv(time,status)~group+age else Surv(time,status)~group,data=patients); ci <- exp(confint(fit)); hr <- exp(coef(fit)); y <- seq_along(hr); plot(hr,y,log="x",xlim=range(c(ci,1)),yaxt="n",ylim=c(.5,length(hr)+.5),ylab="",xlab="Hazard ratio",pch=19); axis(2,at=y,labels=names(hr),las=1); segments(ci[,1],y,ci[,2],y); abline(v=1,lty=2)
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for cox proportional hazards. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare adjusted and unadjusted group coefficients; inspect cox.zph(fit) in R. Record the inputs, observed output and a statistical explanation.

## Meta-analysis forest plot

Study effects are stored on the log risk ratio scale with sampling variances. REML estimates between-study variance; the fixed-effect model assumes a common underlying effect. Heterogeneity and study quality must be considered before interpreting a pooled estimate.

### Worked example 12.4

```r
library(shiny)
library(metafor)
studies <- read.csv("studies.csv")
ui <- fluidPage(titlePanel("Meta-analysis forest plot"), sidebarLayout(sidebarPanel(selectInput("method","Model",c("REML","FE"))), mainPanel(plotOutput("p"))))
server <- function(input, output, session) {
  output$p <- renderPlot({
    fit <- rma(yi=yi,vi=vi,data=studies,method=input$method); forest(fit,slab=studies$study,atransf=exp,xlab="Risk ratio")
  })
}
shinyApp(ui, server)
```

### Reading the code

The sidebar collects the parameters for meta-analysis forest plot. The output identifier `p` connects the plot container to `renderPlot()`. The plot is invalidated when a reactive input it reads changes. 

### Investigation

Compare pooled estimates and interval widths for the two models. Record the inputs, observed output and a statistical explanation.

## Guided laboratory

Run all four applications. For each, record a baseline, change one input, and explain the output using the statistical assumptions discussed above. Reproduce one result independently in an R script. Test an extreme valid input and document any warning.


## Extended worked investigation: Censoring and effect scales

Right censoring means the event was not observed before follow-up ended. It does not imply the patient never experiences the event. A log risk ratio must be exponentiated to interpret the ratio scale.

```r
exp(c(log(0.8), log(1.2)))
```

**Interpretation.** The ratios are 0.8 and 1.2; the first represents 20% lower relative risk, not 20 percentage points.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Compare 20 versus 10 events with equal and unequal denominators.
2. Identify an assumption of risk comparison and describe a situation in which it fails.
3. Compare pooled and group-specific curves.
4. Identify an assumption of kaplan–meier curves and describe a situation in which it fails.
5. Compare adjusted and unadjusted group coefficients; inspect cox.zph(fit) in R.
6. Identify an assumption of cox proportional hazards and describe a situation in which it fails.
7. Compare pooled estimates and interval widths for the two models.
8. Identify an assumption of meta-analysis forest plot and describe a situation in which it fails.
9. Add a text output explaining the numerical result of one application.
10. Design a validation test for an invalid or extreme input.

## Chapter project

Combine at least three of the worked examples into a tabbed application. Add explanatory text, input validation, and a reproducible example. Submit the app source, a README, and a short interpretation of results.

Assessment: statistical correctness (40%), reactive implementation (30%), usability (20%), documentation (10%).

## Further reading

- [Mastering Shiny](https://mastering-shiny.org/)
- [R statistical functions](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/00Index.html)
- [Shiny documentation](https://shiny.posit.co/r/)
- [metafor documentation](https://www.metafor-project.org/)
- [survival package](https://cran.r-project.org/package=survival)


# Chapter 13 — Shiny Modules and Application Architecture

## Learning objectives

By the end of this chapter, readers should be able to explain the design choices in each example, implement the application, test its behavior, and document its limitations.

## Preparation

Install R and the `shiny` package. Run examples from the project root using `shiny::runApp("apps/ch13-example01")`.

## Namespaces and reusable interfaces

A module is a small Shiny application with a defined interface. Without namespacing, two controls called `n` share an identifier and cannot be addressed independently. `NS(id)` constructs a unique identifier for every input and output in a module UI. `moduleServer()` establishes the corresponding server scope. Inside that scope, `input$n` refers to the local control, not a global input. The parent server chooses instance identifiers; they must match the UI identifiers.

In the first example, both instances use the same functions but receive different vectors. Moving one slider should not change the other summary. The return value is a reactive expression: callers must invoke it with parentheses inside a reactive context. Returning the expression rather than its current value preserves the dependency graph.

### Worked example 13.1

```r
library(shiny)
summaryUI <- function(id) {
  ns <- NS(id)
  tagList(sliderInput(ns("n"), "Sample size", 5, 100, 30),
          verbatimTextOutput(ns("stats")))
}
summaryServer <- function(id, values) {
  moduleServer(id, function(input, output, session) {
    selected <- reactive(head(values, input$n))
    output$stats <- renderPrint(summary(selected()))
    selected
  })
}
ui <- fluidPage(titlePanel("Reusable summaries"),
                fluidRow(column(6, summaryUI("a")),
                         column(6, summaryUI("b"))))
server <- function(input, output, session) {
  summaryServer("a", seq_len(100))
  summaryServer("b", sqrt(seq_len(100)))
}
shinyApp(ui, server)
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Passing reactive data between modules

A module should accept explicit arguments rather than reading arbitrary objects from the global environment. This makes the data contract visible. The filter module accepts a reactive data frame and returns a reactive subset. The parent owns the original data and decides how to display the result. This separation allows a different visualization to consume the same filtered data without rewriting the filter.

An empty subset is a legitimate result, not necessarily a programming error. The parent validates the subset before aggregation. For larger applications, place module definitions in `R/` and keep the top-level `app.R` focused on composition. Avoid storing user-specific mutable state outside the server function because global objects may be shared across sessions.

### Worked example 13.2

```r
library(shiny)
filterUI <- function(id) {
  ns <- NS(id)
  sliderInput(ns("range"), "Petal length", 1, 7, c(1,7))
}
filterServer <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    reactive({
      d <- data()
      d[d$Petal.Length >= input$range[1] &
        d$Petal.Length <= input$range[2], , drop = FALSE]
    })
  })
}
ui <- fluidPage(filterUI("filter"), tableOutput("summary"))
server <- function(input, output, session) {
  selected <- filterServer("filter", reactive(iris))
  output$summary <- renderTable({
    d <- selected()
    validate(need(nrow(d)>0, "No matching rows"))
    aggregate(Sepal.Length ~ Species, d, mean)
  })
}
shinyApp(ui, server)
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Guided laboratory

1. Run the first example in a fresh R session.
2. Complete the first three exercises and record expected versus observed behavior.
3. Implement one extension and demonstrate that existing behavior is preserved.
4. Submit the source, test evidence and a short explanation of limitations.


## Extended worked investigation: Module boundaries

A module should have an explicit input and return contract. Namespace IDs in the UI and use local IDs in the module server. Reusing the same module with different instance IDs isolates state.

```r
library(shiny)
summaryUI <- function(id) textOutput(NS(id, "value"))
summaryServer <- function(id, x) moduleServer(id, function(input, output, session) {
 output$value <- renderText(mean(x()))
})
```

**Interpretation.** The reactive argument x must be called as x() inside the renderer.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Explain why duplicate input IDs are problematic.
2. Draw the dependency graph of example 13.2.
3. Add a third summary module.
4. Change the summary module to return a mean.
5. Add a species filter to the filter module.
6. Test an empty subset.
7. Move module functions into R/ modules.
8. Explain why mutable global state is risky.
9. Create a plot module consuming the filtered data.
10. Document the input and return contract of each module.

## Chapter project

Complete the chapter laboratory as a standalone application with a README, explicit dependencies, input validation, and a documented test plan. For Chapter 16, select one capstone pathway and implement its minimum viable product.

| Assessment criterion | Points |
|---|---:|
| Correct implementation | 35 |
| Testing and validation | 25 |
| Usability and accessibility | 20 |
| Documentation and interpretation | 20 |

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [Shinylive](https://github.com/posit-dev/r-shinylive)
- [renv documentation](https://rstudio.github.io/renv/)


# Chapter 14 — Debugging, Testing, and Performance

## Learning objectives

By the end of this chapter, readers should be able to explain the design choices in each example, implement the application, test its behavior, and document its limitations.

## Preparation

Install R and the `shiny` package. Run examples from the project root using `shiny::runApp("apps/ch14-example01")`.

## Validation and failure modes

A blank output can arise from a missing input, an invalid calculation, or a programming error. Distinguish these cases before changing the code. `req()` silently suspends execution when prerequisites are absent; `validate(need())` communicates an actionable message to the reader. Neither substitutes for checking the statistical assumptions of a model. In this example the standard error is defined only for a positive standard deviation and a positive sample size; the interface requires an integer of at least two.

Test boundaries deliberately: zero, negative values, missing values and fractional sample sizes. A valid input of n = 25 and standard deviation 10 must produce 2.000. A useful test specifies both the input and the expected result before running the application.

### Worked example 14.1

```r
library(shiny)
ui <- fluidPage(numericInput("n", "Sample size", 20),
                numericInput("sd", "Standard deviation", 5),
                textOutput("se"))
server <- function(input, output, session) {
  output$se <- renderText({
    validate(need(isTRUE(is.finite(input$n) && input$n >= 2 &&
      input$n == floor(input$n)), "Enter an integer of at least 2."),
      need(isTRUE(is.finite(input$sd) && input$sd > 0),
      "Enter a positive standard deviation."))
    sprintf("Standard error: %.3f", input$sd / sqrt(input$n))
  })
}
shinyApp(ui, server)
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Caching and event-driven computation

Reactive expressions already cache their most recent value until invalidated. `bindCache()` can reuse results for previously encountered keys. The key must include every input that affects the calculation. Here the simulation uses a fixed seed and sample size, making repeated requests deterministic. The session cache avoids sharing cached values across users. `bindEvent()` restricts recalculation to the action button; it follows `bindCache()` in the pipeline.

Measure performance before optimizing. Use `system.time()` for isolated computations and profiling tools for application bottlenecks. A fast application with incorrect cached results is worse than a slow correct one. Never cache sensitive results across users unless the access model explicitly permits it.

### Worked example 14.2

```r
library(shiny)
ui <- fluidPage(sliderInput("n", "Sample size", 5, 100, 30),
                actionButton("go", "Simulate"), plotOutput("p"))
server <- function(input, output, session) {
  means <- reactive({
    set.seed(42)
    replicate(2000, mean(rexp(input$n)))
  }) |> bindCache(input$n, cache = "session") |>
    bindEvent(input$go, ignoreNULL = FALSE)
  output$p <- renderPlot(hist(means(), col="steelblue",
                             main="Sampling means", xlab="Mean"))
}
shinyApp(ui, server)
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Automated server testing

Extract the calculation into a pure function so that it can be tested independently of the interface. `testServer()` then checks reactive behavior without a browser; `shinytest2` can test browser interactions. A passing server test does not prove that the layout is accessible.

```r
library(shiny)
library(testthat)
server <- function(input, output, session) {
  se <- reactive(input$sd / sqrt(input$n))
}
testServer(server, {
  session$setInputs(n = 25, sd = 10)
  expect_equal(se(), 2)
  session$setInputs(n = 100)
  expect_equal(se(), 1)
})
```

## Guided laboratory

1. Run the first example in a fresh R session.
2. Complete the first three exercises and record expected versus observed behavior.
3. Implement one extension and demonstrate that existing behavior is preserved.
4. Submit the source, test evidence and a short explanation of limitations.


## Extended worked investigation: Testing boundaries

A test suite should include normal, boundary and invalid inputs. Caching must include every dependency that changes the result, including user-specific data when relevant.

```r
se <- function(s, n) { stopifnot(s >= 0, n > 0); s/sqrt(n) }
stopifnot(se(12, 36) == 2, se(0, 1) == 0)
stopifnot(inherits(try(se(12, 0), silent = TRUE), "try-error"))
```

**Interpretation.** All three assertions should pass.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Test n=25 and sd=10.
2. Test a fractional sample size.
3. Compare req() with validate().
4. Extract the standard error into a pure function.
5. Write three unit tests for that function.
6. Add a missing-input test.
7. Explain why a fixed seed matters for caching.
8. Add a distribution choice and update the cache key.
9. Measure simulation time for two sample sizes.
10. Write an accessibility test checklist.

## Chapter project

Complete the chapter laboratory as a standalone application with a README, explicit dependencies, input validation, and a documented test plan. For Chapter 16, select one capstone pathway and implement its minimum viable product.

| Assessment criterion | Points |
|---|---:|
| Correct implementation | 35 |
| Testing and validation | 25 |
| Usability and accessibility | 20 |
| Documentation and interpretation | 20 |

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [Shinylive](https://github.com/posit-dev/r-shinylive)
- [renv documentation](https://rstudio.github.io/renv/)


# Chapter 15 — Deploying and Sharing Shiny Applications

## Learning objectives

By the end of this chapter, readers should be able to explain the design choices in each example, implement the application, test its behavior, and document its limitations.

## Preparation

Install R and the `shiny` package. Run examples from the project root using `shiny::runApp("apps/ch15-example01")`.

## A portable application

Deployment begins with a self-contained directory. Include the app source, necessary data, and dependency documentation. Avoid absolute file paths, credentials, and references to objects in the developer’s interactive R session. Test the app in a fresh R session before publishing. The example uses only base R and Shiny and is a candidate for browser-based deployment.

A static site serves files; it does not run an ordinary R server. Shinylive uses WebAssembly to execute compatible R code in the browser. Package availability, browser memory and startup time can constrain this approach. Server-hosted Shiny instead executes R on a remote machine, which can support a broader range of packages and controlled data access.

### Worked example 15.1

```r
library(shiny)
ui <- fluidPage(titlePanel("Normal probability"),
                sliderInput("z", "Standardized cutoff", -4, 4, 1.96, .01),
                textOutput("prob"), plotOutput("curve"))
server <- function(input, output, session) {
  output$prob <- renderText(sprintf("P(Z <= z) = %.4f", pnorm(input$z)))
  output$curve <- renderPlot({
    curve(dnorm(x), -4, 4, xlab="z", ylab="Density")
    x <- seq(-4, input$z, length.out=200)
    polygon(c(-4,x,input$z), c(0,dnorm(x),0), col="skyblue", border=NA)
    curve(dnorm(x), add=TRUE)
  })
}
shinyApp(ui, server)
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Deployment workflows

For a public server-hosted app, install `rsconnect`, configure your account through the hosting service instructions, and deploy from the project root:

```r
rsconnect::deployApp("apps/ch15-example01")
```

For a static browser-hosted version, install `shinylive` and export the application:

```r
shinylive::export("apps/ch15-example01", "site/normal-probability")
```

Serve the exported directory over HTTP and test in a fresh browser. Upload the generated files to a GitHub repository and configure Cloudflare Pages to publish the appropriate output directory. Do not commit account tokens. A Quarto book can link to the exported app or embed it after testing its URL and layout. For institutional or sensitive data, consult the institution’s approved hosting and authentication policies; browser-side apps expose their bundled data to readers.

Use `renv::init()` and `renv::snapshot()` to record dependencies after testing, and `renv::restore()` on a fresh machine. A lockfile records R packages but does not install system libraries or Quarto itself.

## Guided laboratory

1. Run the first example in a fresh R session.
2. Complete the first three exercises and record expected versus observed behavior.
3. Implement one extension and demonstrate that existing behavior is preserved.
4. Submit the source, test evidence and a short explanation of limitations.


## Extended worked investigation: Deployment decisions

Static hosting serves files rather than executing R processes. Shinylive runs compatible R code in the browser; server hosting is required for incompatible packages or protected server-side resources. Never bundle secrets into a browser app.

```r
install.packages("shinylive")
# Run from a directory containing app.R:
# shinylive::export(".", "site")
```

**Interpretation.** Export is only a first step; test the exported app over HTTP and verify package support.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. List all dependencies of the example.
2. Run the app in a clean R session.
3. Explain static versus server hosting.
4. Export the app with Shinylive.
5. Test the exported app on a second browser.
6. Explain why credentials must not be committed.
7. Create a dependency lockfile.
8. Write a deployment README.
9. Describe a rollback plan.
10. Compare hosting choices for confidential data.

## Chapter project

Complete the chapter laboratory as a standalone application with a README, explicit dependencies, input validation, and a documented test plan. For Chapter 16, select one capstone pathway and implement its minimum viable product.

| Assessment criterion | Points |
|---|---:|
| Correct implementation | 35 |
| Testing and validation | 25 |
| Usability and accessibility | 20 |
| Documentation and interpretation | 20 |

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [Shinylive](https://github.com/posit-dev/r-shinylive)
- [renv documentation](https://rstudio.github.io/renv/)


# Chapter 16 — Comprehensive Capstone Projects

## Learning objectives

By the end of this chapter, readers should be able to explain the design choices in each example, implement the application, test its behavior, and document its limitations.

## Preparation

Install R and the `shiny` package. Run examples from the project root using `shiny::runApp("apps/ch16-example01")`.

## A complete research prototype

A capstone begins with a question, not a dashboard. The wellness prototype asks whether sleep duration is associated with stress in a synthetic dataset. The interface filters by major, while the server computes a regression and displays a plot. The model is reactive so both outputs use the same fitted object. The analysis is descriptive: neither a slope nor a small p-value establishes causality.

Before expanding the prototype, write acceptance criteria. A user must be able to select a major, see matching observations, obtain a model summary and receive a clear message when the data cannot support fitting. Document the units of each variable, the synthetic nature of the data, and the limitations of subgroup comparisons. Add residual diagnostics and uncertainty intervals before presenting the model as a research tool.

### Worked example 16.1

```r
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
```

### Investigation

Run the application, change one input at a time, and record which outputs change. Explain the observed behavior using the reactive dependency graph.

## Six capstone pathways

| Project | Minimum viable product | Validation and extension |
|---|---|---|
| Student wellness | Filter, scatterplot, regression | Compare coefficients with a direct R fit; add diagnostics and report |
| Statistics laboratory | Normal probability and CLT tabs | Compare simulation means with theory; add interval coverage |
| Survival explorer | Grouped Kaplan–Meier curves with censor marks | Compare with `survfit`; add risk tables and Cox diagnostics |
| Meta-analysis | Random-effects forest plot using synthetic studies | Compare pooled estimate with `metafor`; add sensitivity analysis |
| Mathematics laboratory | Function plot and numerical integral | Compare with analytic integrals; add derivative and Riemann sum views |
| Public health dashboard | Synthetic region-by-year rates and trend plots | Check denominators and missingness; add accessible geographic display |

Each pathway requires a requirements document, data dictionary, modular source code, at least five test cases, a user guide and a deployment decision. These are project briefs, not six finished applications.

## Guided laboratory

1. Run the first example in a fresh R session.
2. Complete the first three exercises and record expected versus observed behavior.
3. Implement one extension and demonstrate that existing behavior is preserved.
4. Submit the source, test evidence and a short explanation of limitations.


## Extended worked investigation: Acceptance criteria

Translate a research question into observable behavior. Specify the dataset, expected output, invalid input behavior and interpretation limits. A project is not complete merely because its interface renders.

```r
d <- data.frame(group = c("A", "A", "B"), score = c(2, 4, 9))
aggregate(score ~ group, d, mean)
```

**Interpretation.** Expected group means are A = 3 and B = 9; use these as a deterministic acceptance test.

**Check your understanding.** Explain what the example establishes and identify one limitation. Reproduce the result before adapting it to a Shiny interface.

## Practice exercises

1. Write a research question.
2. Identify the intended audience.
3. Create a data dictionary.
4. Sketch the interface.
5. Specify five acceptance tests.
6. Add a diagnostic plot.
7. Explain the limits of the regression.
8. Create a module for filtering.
9. Write a user guide.
10. Present a deployment and maintenance plan.

## Chapter project

Complete the chapter laboratory as a standalone application with a README, explicit dependencies, input validation, and a documented test plan. For Chapter 16, select one capstone pathway and implement its minimum viable product.

| Assessment criterion | Points |
|---|---:|
| Correct implementation | 35 |
| Testing and validation | 25 |
| Usability and accessibility | 20 |
| Documentation and interpretation | 20 |

## Further reading

- [Shiny documentation](https://shiny.posit.co/r/)
- [Mastering Shiny](https://mastering-shiny.org/)
- [Shinylive](https://github.com/posit-dev/r-shinylive)
- [renv documentation](https://rstudio.github.io/renv/)


## Interactive investigation

Download the application source (`capstone-math.zip`, in companion source package). Run `shiny::runApp("apps/capstone-math")` from the project root. Compare midpoint and left rules as the number of rectangles increases.

Record three settings, the resulting output, and an explanation. The optional browser build can be generated using `scripts/export-browser.R`.


# Application gallery

Run each application from the project root using `shiny::runApp("apps/NAME")`. Source archives are available below. Browser builds are optional and must be exported and tested before publishing.

| Application | Source |
|---|---|
| `capstone-math` | Download (`capstone-math.zip`, in companion source package) |
| `capstone-meta` | Download (`capstone-meta.zip`, in companion source package) |
| `capstone-public-health` | Download (`capstone-public-health.zip`, in companion source package) |
| `capstone-statistics` | Download (`capstone-statistics.zip`, in companion source package) |
| `capstone-survival` | Download (`capstone-survival.zip`, in companion source package) |
| `capstone-wellness` | Download (`capstone-wellness.zip`, in companion source package) |
| `ch01-example03` | Download (`ch01-example03.zip`, in companion source package) |
| `ch01-example04` | Download (`ch01-example04.zip`, in companion source package) |
| `ch02-example01` | Download (`ch02-example01.zip`, in companion source package) |
| `ch02-example02` | Download (`ch02-example02.zip`, in companion source package) |
| `ch02-example03` | Download (`ch02-example03.zip`, in companion source package) |
| `ch02-example04` | Download (`ch02-example04.zip`, in companion source package) |
| `ch02-example05` | Download (`ch02-example05.zip`, in companion source package) |
| `ch03-example01` | Download (`ch03-example01.zip`, in companion source package) |
| `ch03-example02` | Download (`ch03-example02.zip`, in companion source package) |
| `ch03-example03` | Download (`ch03-example03.zip`, in companion source package) |
| `ch03-example05` | Download (`ch03-example05.zip`, in companion source package) |
| `ch04-example01` | Download (`ch04-example01.zip`, in companion source package) |
| `ch04-example02` | Download (`ch04-example02.zip`, in companion source package) |
| `ch04-example03` | Download (`ch04-example03.zip`, in companion source package) |
| `ch04-example04` | Download (`ch04-example04.zip`, in companion source package) |
| `ch04-example05` | Download (`ch04-example05.zip`, in companion source package) |
| `ch05-example01` | Download (`ch05-example01.zip`, in companion source package) |
| `ch05-example02` | Download (`ch05-example02.zip`, in companion source package) |
| `ch05-example03` | Download (`ch05-example03.zip`, in companion source package) |
| `ch05-example04` | Download (`ch05-example04.zip`, in companion source package) |
| `ch06-example01` | Download (`ch06-example01.zip`, in companion source package) |
| `ch06-example02` | Download (`ch06-example02.zip`, in companion source package) |
| `ch06-example03` | Download (`ch06-example03.zip`, in companion source package) |
| `ch06-example04` | Download (`ch06-example04.zip`, in companion source package) |
| `ch07-example01` | Download (`ch07-example01.zip`, in companion source package) |
| `ch07-example02` | Download (`ch07-example02.zip`, in companion source package) |
| `ch07-example03` | Download (`ch07-example03.zip`, in companion source package) |
| `ch07-example04` | Download (`ch07-example04.zip`, in companion source package) |
| `ch08-example01` | Download (`ch08-example01.zip`, in companion source package) |
| `ch08-example02` | Download (`ch08-example02.zip`, in companion source package) |
| `ch08-example03` | Download (`ch08-example03.zip`, in companion source package) |
| `ch08-example04` | Download (`ch08-example04.zip`, in companion source package) |
| `ch09-example01` | Download (`ch09-example01.zip`, in companion source package) |
| `ch09-example02` | Download (`ch09-example02.zip`, in companion source package) |
| `ch09-example03` | Download (`ch09-example03.zip`, in companion source package) |
| `ch09-example04` | Download (`ch09-example04.zip`, in companion source package) |
| `ch10-example01` | Download (`ch10-example01.zip`, in companion source package) |
| `ch10-example02` | Download (`ch10-example02.zip`, in companion source package) |
| `ch10-example03` | Download (`ch10-example03.zip`, in companion source package) |
| `ch10-example04` | Download (`ch10-example04.zip`, in companion source package) |
| `ch11-example01` | Download (`ch11-example01.zip`, in companion source package) |
| `ch11-example02` | Download (`ch11-example02.zip`, in companion source package) |
| `ch11-example03` | Download (`ch11-example03.zip`, in companion source package) |
| `ch11-example04` | Download (`ch11-example04.zip`, in companion source package) |
| `ch12-example01` | Download (`ch12-example01.zip`, in companion source package) |
| `ch12-example02` | Download (`ch12-example02.zip`, in companion source package) |
| `ch12-example03` | Download (`ch12-example03.zip`, in companion source package) |
| `ch12-example04` | Download (`ch12-example04.zip`, in companion source package) |
| `ch13-example01` | Download (`ch13-example01.zip`, in companion source package) |
| `ch13-example02` | Download (`ch13-example02.zip`, in companion source package) |
| `ch14-example01` | Download (`ch14-example01.zip`, in companion source package) |
| `ch14-example02` | Download (`ch14-example02.zip`, in companion source package) |
| `ch15-example01` | Download (`ch15-example01.zip`, in companion source package) |
| `ch16-example01` | Download (`ch16-example01.zip`, in companion source package) |


# About the author

Abraham Ayebo is an Associate Professor at the University of Minnesota Rochester. His teaching and scholarly interests include mathematics, statistics, mathematics education and computational approaches to quantitative learning. This book brings together his interests in statistical education, health-science applications and reproducible computational research.


# Appendix A — Essential R Programming for Shiny

R vectors contain values of a common type. A data frame stores columns of equal length, potentially of different types. Shiny inputs often arrive as character strings even when they represent a column name. Use `d[[input$variable]]` to retrieve that column rather than `d$input$variable`.

```r
x <- c(4, 6, NA, 8)
mean(x, na.rm = TRUE)
d <- data.frame(group = c("A", "B", "A"), score = c(4, 6, 8))
d[d$group == "A", , drop = FALSE]
```

The mean is 6. Removing missing values changes the denominator; report the number of observed values alongside the mean. Logical indexing selects rows, while double brackets extract a single column. Preserve the data frame structure with `drop = FALSE`.

## Functions and scope

```r
summarize_numeric <- function(x) {
  stopifnot(is.numeric(x))
  x <- x[is.finite(x)]
  c(n = length(x), mean = if (length(x)) mean(x) else NA_real_,
    sd = if (length(x) > 1) sd(x) else NA_real_)
}
summarize_numeric(c(4, 6, NA, 8))
```

A function should return a predictable type even for empty input. Here the standard deviation is 2. Test empty, singleton and ordinary vectors before connecting the function to Shiny. Use `set.seed()` for reproducible simulations, and keep random generation separate from display code.


# Appendix B — Shiny Functions Reference

| Function | Role | Important detail |
|---|---|---|
| `fluidPage()` | Page layout | Wrap UI elements |
| `sliderInput()` | Numeric input | Specify bounds and initial value |
| `selectInput()` | Choice input | Values may be strings |
| `numericInput()` | Numeric entry | Validate server-side |
| `actionButton()` | Event counter | Initial value is zero |
| `plotOutput()` | Plot placeholder | Match output ID |
| `renderPlot()` | Plot renderer | Runs in reactive context |
| `renderText()` | Text renderer | Return displayable text |
| `reactive()` | Cached computation | Call with parentheses |
| `reactiveVal()` | Mutable reactive value | Read with no argument, write with one |
| `observeEvent()` | Event-driven side effect | Avoid using for pure calculations |
| `bindEvent()` | Event binding | Controls invalidation |
| `req()` | Silent prerequisite | Stops current calculation |
| `validate()` / `need()` | User-facing validation | Explain corrective action |
| `moduleServer()` | Module server | Use a unique instance ID |
| `NS()` | Namespace | Prefix module UI IDs |
| `downloadHandler()` | File export | Write to supplied path |
| `testServer()` | Server testing | Set inputs and assert results |
| `bindCache()` | Computation caching | Include all result dependencies |

## Choosing a reactive primitive

Use `reactive()` for a reusable computed value, a renderer for presentation, and an observer for a side effect. For an expensive calculation triggered by a button, use `reactive({...}) |> bindEvent(input$run)`. A renderer consuming that result should not independently repeat the expensive calculation.


# Appendix C — HTML, CSS, and JavaScript Fundamentals

Shiny generates HTML from R functions. HTML describes structure, CSS controls presentation, and JavaScript handles browser-side behavior. Start with semantic headings and labels before introducing custom styling.

```r
library(shiny)
ui <- fluidPage(
  tags$head(tags$style(HTML(".note { padding: 1rem; border: 1px solid #64748b; }"))),
  tags$h2("Research summary"),
  tags$p(class = "note", "Synthetic data only."),
  textInput("query", "Search term"), textOutput("result")
)
server <- function(input, output, session) {
  output$result <- renderText(input$query)
}
shinyApp(ui, server)
```

The CSS selector `.note` targets elements with that class. The input has a visible label. Do not pass untrusted input into `HTML()`; normal text rendering escapes markup. Prefer standard Shiny controls to custom JavaScript where possible. For browser integration, `Shiny.setInputValue("event", value, {priority: "event"})` can send an event to the server after Shiny initializes. Test keyboard navigation, zoom and contrast.


# Appendix D — Git and GitHub for Shiny Developers

A repository records changes to source files. A commit is a snapshot; a push transfers commits to a remote. A deployment is separate from a push unless a build pipeline is configured.

```bash
git init
git add .
git commit -m "Initial Shiny application"
```

Create an empty GitHub repository, then follow its remote setup instructions. Alternatively use GitHub Desktop to create or clone the repository, review changed files, commit and push. Keep credentials, private data, `.Renviron`, and local caches out of version control. Use `.gitignore` before staging files. If a credential was committed, revoke it; deleting the latest file does not remove historical copies.

## Reproducibility

Run `renv::init()` in the project, install dependencies, then `renv::snapshot()`. A collaborator can use `renv::restore()`. Record the R version and system requirements. A lockfile does not guarantee that browser-based WebAssembly builds support every package. Static hosting can serve exported Shinylive applications but cannot run an ordinary R server.


# Appendix E — Common Errors and Troubleshooting

| Symptom | Likely cause | Diagnostic action |
|---|---|---|
| Blank plot | ID mismatch | Compare `plotOutput` and `output$` names |
| Reactive context error | Input read outside reactive scope | Move read inside reactive or renderer |
| Object is a function | Reactive not called | Use `filtered()` rather than `filtered` |
| Missing package | Dependency absent | Install in active R environment |
| Empty table | Filters exclude rows | Display row count and validation |
| Invalid model | Too few observations or constant predictor | Check sample size and variation |
| Upload fails | Invalid schema or size | Validate file before analysis |
| Works locally only | Path or package mismatch | Use relative paths and deployment logs |

## Debugging protocol

Reproduce the issue with a minimal dataset, record input values, inspect the R console, and isolate the calculation in an ordinary R function. Test that function with known answers. Reconnect it to Shiny only after the computation is correct. Avoid displaying stack traces or private records in public error messages. Test the original failure and a normal case after making a correction.


# Appendix F — Datasets and Data Dictionaries


All datasets are synthetic and must not be used for clinical or institutional decisions. The intended units below are instructional conventions.

## student-wellness.csv

300 records.

| Variable | Meaning |
|---|---|
| `StudyHours` | Study hours (synthetic; intended weekly measure) |
| `SleepHours` | Sleep hours (synthetic; intended nightly measure) |
| `StressScore` | Synthetic numerical stress score; not a validated clinical scale |
| `GPA` | Synthetic grade point average |
| `Major` | Academic major category |

## patients.csv

240 records.

| Variable | Meaning |
|---|---|
| `time` | Positive follow-up duration; use generic time units |
| `status` | 1 = event, 0 = right censored |
| `group` | Synthetic comparison group |
| `age` | Age in years |

## studies.csv

12 records.

| Variable | Meaning |
|---|---|
| `study` | Study identifier |
| `yi` | Estimated log risk ratio |
| `vi` | Sampling variance of log risk ratio |

Use `read.csv()` and inspect `str()`, `summary()` and `colSums(is.na(d))` before analysis. Do not assume that synthetic associations generalize to real populations.


# Appendix G — Selected Exercise Solutions



## Chapter 1: Input and output contracts

Solution to the extended worked investigation: Compare 5 and 30 breaks; the apparent peaks can change while the sample mean remains fixed.

A histogram is a count of observations within intervals, not a density unless explicitly normalized. Changing bins changes the representation, not the observations. Keep the dataset fixed when comparing settings.

## Chapter 2: Interface state

Solution to the extended worked investigation: The displayed label is Waiting time, but the value returned is waiting.

A visible label explains a control to the reader; an identifier connects it to server code. Two controls with the same ID create ambiguity. Group controls by task rather than by R function.

## Chapter 3: Server computation

Solution to the extended worked investigation: The mean is 4 and the sample standard deviation is 2.

Separate numerical computation from presentation. An output should not be the source of another output; both should consume the same reactive calculation. This makes testing easier.

## Chapter 4: Reactive invalidation

Solution to the extended worked investigation: The test sets x to 3 and checks the computation independently of the browser.

A reactive expression is lazy and cached until a dependency changes. An observer is appropriate for side effects. Changing an unrelated input should not invalidate a computation that does not read it.

## Chapter 5: Visual comparison

Solution to the extended worked investigation: The relationship is generally negative; vehicle weight alone does not establish a causal effect.

Use consistent axes and units when comparing groups. Automatic axis rescaling can exaggerate differences. A scatterplot can reveal nonlinearity and outliers but cannot establish causation.

## Chapter 6: Missingness and filtering

Solution to the extended worked investigation: Two observed values, one missing value, mean 5.

A filter defines the population represented by a result. Report the number of retained rows and the number of missing values. A zero-row result is not evidence of a zero mean.

## Chapter 7: Dashboard metrics

Solution to the extended worked investigation: There are 11 four-cylinder cars; mean fuel economy is about 26.66 mpg.

A value box needs a denominator, units and a time or filter context. A large number without context can mislead. Ensure all cards update from the same filtered data.

## Chapter 8: File validation

Solution to the extended worked investigation: The valid data frame passes; a character score column fails.

An uploaded filename is not proof of file type or schema. Parse cautiously, limit size, validate column names and numeric types, and never execute uploaded content.

## Chapter 9: Simulation accuracy

Solution to the extended worked investigation: The estimate should be close to 0.975, not necessarily identical.

Monte Carlo estimates fluctuate. For independent Bernoulli trials the estimated standard error is approximately sqrt(p(1-p)/B). Increasing B by four roughly halves simulation error.

## Chapter 10: Inference and assumptions

Solution to the extended worked investigation: The mean is 42; the two-sided test does not reject at 0.05.

A confidence interval describes a procedure with long-run coverage, not a probability that a fixed parameter lies in an observed interval. A one-sample t procedure assumes independent observations and approximate normality for small samples.

## Chapter 11: Prediction versus explanation

Solution to the extended worked investigation: Inspect curvature and spread; in-sample residuals are not independent test errors.

A fitted relationship is not automatically a useful predictor. Evaluate on held-out observations, and perform preprocessing using training data only. Residual patterns can reveal model misspecification.

## Chapter 12: Censoring and effect scales

Solution to the extended worked investigation: The ratios are 0.8 and 1.2; the first represents 20% lower relative risk, not 20 percentage points.

Right censoring means the event was not observed before follow-up ended. It does not imply the patient never experiences the event. A log risk ratio must be exponentiated to interpret the ratio scale.

## Chapter 13: Module boundaries

Solution to the extended worked investigation: The reactive argument x must be called as x() inside the renderer.

A module should have an explicit input and return contract. Namespace IDs in the UI and use local IDs in the module server. Reusing the same module with different instance IDs isolates state.

## Chapter 14: Testing boundaries

Solution to the extended worked investigation: All three assertions should pass.

A test suite should include normal, boundary and invalid inputs. Caching must include every dependency that changes the result, including user-specific data when relevant.

## Chapter 15: Deployment decisions

Solution to the extended worked investigation: Export is only a first step; test the exported app over HTTP and verify package support.

Static hosting serves files rather than executing R processes. Shinylive runs compatible R code in the browser; server hosting is required for incompatible packages or protected server-side resources. Never bundle secrets into a browser app.

## Chapter 16: Acceptance criteria

Solution to the extended worked investigation: Expected group means are A = 3 and B = 9; use these as a deterministic acceptance test.

Translate a research question into observable behavior. Specify the dataset, expected output, invalid input behavior and interpretation limits. A project is not complete merely because its interface renders.
