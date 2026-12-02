library(shiny)
library(ggplot2)

set.seed(2025)
n <- 400
age <- sample(35:85, n, replace = TRUE)

demo_data <- data.frame(
  Age = age,
  Years_Smoked = pmin(sample(0:45, n, replace = TRUE), age - 18),
  Tumor_Size_cm = round(runif(n, 0.5, 9.5), 1),
  Stage_of_Cancer = factor(sample(c("I", "II", "III", "IV"), n, replace = TRUE)),
  Treatment_Type = factor(sample(
    c("Surgery", "Radiotherapy", "Chemotherapy"), n, replace = TRUE
  ))
)

numeric_vars <- c("Age", "Years_Smoked", "Tumor_Size_cm")
category_vars <- c("Stage_of_Cancer", "Treatment_Type")

ui <- fluidPage(
  titlePanel("Lung Cancer Data Exploration"),
  p(strong("Synthetic demo data."), "This app contains no real patient records."),
  sidebarLayout(
    sidebarPanel(
      selectInput("x", "X-axis", numeric_vars, selected = "Years_Smoked"),
      selectInput("y", "Y-axis", numeric_vars, selected = "Tumor_Size_cm"),
      selectInput("colour", "Colour by", category_vars),
      checkboxInput("trend", "Show overall linear trend", FALSE)
    ),
    mainPanel(
      plotOutput("scatter"),
      h4("Summary statistics"),
      verbatimTextOutput("summary")
    )
  )
)

server <- function(input, output, session) {
  output$scatter <- renderPlot({
    plot <- ggplot(demo_data, aes(x = .data[[input$x]], y = .data[[input$y]])) +
      geom_point(aes(colour = .data[[input$colour]]), alpha = 0.55) +
      labs(x = input$x, y = input$y, colour = input$colour) +
      theme_minimal()

    if (input$trend && input$x != input$y) {
      plot <- plot + geom_smooth(method = "lm", formula = y ~ x, se = FALSE)
    }

    plot
  })

  output$summary <- renderPrint({
    summary(demo_data[unique(c(input$x, input$y))])
  })
}

shinyApp(ui, server)
