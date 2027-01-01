#here, we seek to convert the excel files into CSV files
library(here)
library(readxl)
library(readr)

dir.create(here("Converted datasets"), showWarnings = FALSE)

#Function that reads one sheet of an Excel file and saves it as a CSV file
convert <- function(folder, file, sheet, skip, csv) {
  data <- read_excel(here("New raw datasets", folder, file), sheet = sheet, skip = skip)
  write_csv(data, here("Converted datasets", csv))
  }
  
#Poverty rates
convert("Poverty Rates", "base-cc-filosofi-2015.xls", "DEP", 5, "poverty_2015.csv")
convert("Poverty Rates", "base-cc-filosofi-2016.xls", "DEP", 5, "poverty_2016.csv")
convert("Poverty Rates", "base-cc-filosofi-2017.xlsx", "DEP", 5, "poverty_2017.csv")
convert("Poverty Rates", "base-cc-filosofi-2018-geo2021.xlsx", "DEP", 5, "poverty_2018.csv")
convert("Poverty Rates", "base-cc-filosofi-2019-geo2022.xlsx", "DEP", 5, "poverty_2019.csv")
convert("Poverty Rates", "base-cc-filosofi-2020-geo2023.xlsx", "DEP", 5, "poverty_2020.csv")
convert("Poverty Rates", "base-cc-filosofi-2021-geo2025.xlsx", "DEP", 3, "poverty_2021.csv")
convert("Poverty Rates", "30_RPC-33_PAU-33J_FigureT1.xlsx", "Données", 3, "poverty_2023.csv")
  
# Population: one sheet per year
for (year in as.character(2015:2023)) {
convert("Population", "estim-pop-dep-sexe-gca-1975-2026.xlsx", year, 4,
         paste0("population_", year, ".csv"))
}
  
# Unemployment and social housing
convert("Unemployment rates", "sl_etc_2026T3.xls", "Département", 3, "unemployment.csv")
convert("Social Housing", "resultats_rpls_2024_v4.xlsx", "DEPARTEMENT", 5, "social_housing.csv")
  
# Social minima
minima_file <- "minima-sociaux-donnees-departementales par dispositif.xlsx"
convert("Social Minima", minima_file, "Tableau 11", 3, "rsa.csv")
convert("Social Minima", minima_file, "Tableau 1", 2, "aah.csv")
convert("Social Minima", minima_file, "Tableau 6", 2, "ass.csv")
convert("Social Minima", minima_file, "Tableau 7", 2, "aspa.csv")
convert("Social Minima", "rsa-prime-activite-donnees-departementales.xlsx", "Tableau 10", 2, "ppa.csv")