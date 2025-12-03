# Pipeline for targets
# 
# Author : Julie Barreau
# Email : barreau.julie85@gmail.com
# Date : 2025/12/03



## Load packages ----
library(targets)
library(tarchetypes)
library(ggplot2)

# Load functions ----
tar_source()

## Pipeline
list(

  # Make the workflow depends on the raw data file
  tar_target(name = raw_sp_list, command = here::here("data", "wildfinder", "wildfinder-mammals_list.csv"), 
             format = "file"), 
  
  tar_target(name = raw_eco_list, command = here::here("data", "wildfinder", "wildfinder-ecoregions_list.csv"), 
             format = "file"), 

  tar_target(name = raw_sp_eco, command = here::here("data", "wildfinder", "wildfinder-ecoregions_species.csv"), 
             format = "file"), 
  
  # Read the data and return a data.frame
  tar_target(name = sp_list, command = read_sp_list(raw_sp_list)),

  tar_target(name = eco_list, command = read_eco_list(raw_eco_list)),

  tar_target(name = sp_eco, command = read_sp_eco(raw_sp_eco)),
  

  # Select species 
  tar_target(name = sp_list_choose, command = select_species(sp_list, family = "Ursidae")),

  # Add ecoregions to species list 
  tar_target(name = sp_eco_list, command = add_ecoregions(sp_list_choose, sp_eco, eco_list)),

  # Count 
  tar_target(name = counts_data, command = count_ecoregions(sp_eco_list)),

  # Plot
  tar_target(name = plot_count, command = make_hist(counts_data))
)

