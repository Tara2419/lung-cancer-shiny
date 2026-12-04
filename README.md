# Lung Cancer Data Exploration with R and Shiny

A Digital Health course project by Tahereh Tatarijeh, completed as part of the MSc in Global Public Health at Deggendorf Institute of Technology.

**Project grade:** 1.3 (German grading scale)

## Project overview

I built an interactive R Shiny app to explore a lung cancer dataset from Kaggle. The app lets users select variables, colour observations by category, add a trend line, and view summary statistics.

## Analysis

I cleaned the data in R and used descriptive statistics and visualizations to explore smoking history, tumour size, cancer stage, treatment type, and recorded survival duration. The analyses were exploratory and designed to describe patterns in the dataset.
## Public demo

The original coursework used a dataset from Kaggle. This public Shiny demo generates synthetic data on startup and contains no real patient records. The plots and summary statistics illustrate the app’s features.
![R Shiny demo showing a scatter plot and summary statistics using synthetic data](./shiny-demo.png)
## Run locally

1. Download this repository as a ZIP file and extract it.
2. Install the required R packages if needed:

   ```r
   install.packages(c("shiny", "ggplot2"))
   ```

3. Open `app.R` in RStudio and click **Run App**.
