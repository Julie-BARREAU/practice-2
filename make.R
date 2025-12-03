# Download PanTHERIA and WWF WildFinder databases
#
# This project aims to download PanTHERIA and WWF WildFinder databases. It is 
# structured as a research compendium to be reproducible. This is the result of
# the Practice 1 of the training course Reproducible Research in Computational 
# Ecology available at: 
# <https://rdatatoolbox.github.io/chapters/ex-compendium.html>.
#
# Author: Barreau Julie
# Email: barreau.julie85@gmail.com
# Date: 2024/12/02


# Setup project ----

## Install packages ----

devtools::install_deps(upgrade = "never")


## Load packages & functions ----

# devtools::load_all()



# Run project ----

## Download raw data ----

# source(here::here("analyses", "download-data.R"))
dl_wildfinder_data()


## Make report ----

targets::tar_make()

# quarto::quarto_render(input          = here::here("index.qmd"), 
#                       execute_params = list(mammals_family = "Canidae"))
