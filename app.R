library(shiny)
library(tidyverse)
library(DT)

source("functions/qc_functions.R")

ehr <- read.csv("data/ehr_dirty.csv")

ui <- fluidPage(
  
  titlePanel("Clinical Data Quality Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput("var",
                  "Variable distribution",
                  choices = names(ehr)),
      
      downloadButton("download_qc","Download QC Report")
      
    ),
    
    mainPanel(
      
      tabsetPanel(
        
        tabPanel("QC Summary",
                 DTOutput("qc_summary")
        ),
        
        tabPanel("Missingness",
                 plotOutput("missing_plot"),
                 DTOutput("missing_table")
        ),
        
        tabPanel("Range Checks",
                 plotOutput("range_plot"),
                 DTOutput("range_table")
        ),
        
        tabPanel("Logical Checks",
                 DTOutput("logic_table")
        ),
        
        tabPanel("Duplicates",
                 DTOutput("dup_table")
        ),
        
        tabPanel("Medication Conflict",
                 DTOutput("med_table")
        ),
        
        tabPanel("Distribution",
                 plotOutput("dist_plot")
        )
        
      )
      
    )
    
  )
  
)
