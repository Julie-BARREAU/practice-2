make_hist <- function(x) {
  
  #x = targets::tar_read("counts_data")
  
  ggplot(data = x, aes(x = stats::reorder(.data$sci_name, .data$n_ecoregions), 
                       y = .data$n_ecoregions)) +
    geom_bar(stat = "identity") +
    coord_flip() +
    theme_bw() +
    labs(y = "Number of distinct ecoregions", x = "")
  
}