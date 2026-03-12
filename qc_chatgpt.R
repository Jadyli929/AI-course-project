## 1. Create Synthetic Longitudinal EHR Dataset
library(tidyverse)
library(lubridate)

set.seed(42)

n_patients <- 800
max_visits <- 8

patients <- tibble(
  patient_id = 1:n_patients,
  sex = sample(c("M","F"), n_patients, replace=TRUE),
  birth_year = sample(1935:2005, n_patients, replace=TRUE)
)

ehr <- patients %>%
  rowwise() %>%
  do({
    
    n_visits <- sample(2:max_visits,1)
    
    visit_dates <- sort(sample(
      seq.Date(as.Date("2018-01-01"),
               as.Date("2024-01-01"),
               by="day"),
      n_visits
    ))
    
    tibble(
      patient_id = .$patient_id,
      visit_id = 1:n_visits,
      visit_date = visit_dates,
      sex = .$sex,
      age = year(visit_dates) - .$birth_year,
      height_cm = rnorm(n_visits,170,10),
      weight_kg = rnorm(n_visits,75,15),
      bmi = weight_kg / (height_cm/100)^2,
      sbp = rnorm(n_visits,120,15),
      dbp = rnorm(n_visits,75,10),
      heart_rate = rnorm(n_visits,70,12),
      glucose = rnorm(n_visits,100,25),
      diagnosis = sample(c("I10","E11","J45","Z00"), n_visits, TRUE),
      medication = sample(c("Metformin","Lisinopril","None"), n_visits, TRUE),
      smoker = sample(c(0,1), n_visits, TRUE),
      death = sample(c(0,1), n_visits, TRUE, prob=c(.97,.03))
    )
    
  }) %>%
  ungroup()