library(targets)
options(tidyverse.quiet = TRUE)

tar_option_set(packages = c("yaml","DBI","odbc","dplyr","data.table","arrow","readr","logger","glue"))

list(
  tar_target(config, yaml::read_yaml("config/config.yml")),

  tar_target(raw_data_csv, "data_raw/sample_data.csv", format = "file"),
  tar_target(raw_data, readr::read_csv(raw_data_csv, show_col_types = FALSE)),

  tar_target(cleaned, {
    dt <- data.table::as.data.table(raw_data)
    dt[, date := as.IDate(date, "%Y-%m-%d")]
    dt <- dt[!is.na(id)]
    dt
  }),

  tar_target(validated, {
    source("R/validation.R")
    validate_dataset(cleaned)
    cleaned
  }),

  tar_target(aggregates, {
    dplyr::as_tibble(validated) %>%
      dplyr::group_by(region, ym = format(date, "%Y-%m")) %>%
      dplyr::summarise(count = n(), total_value = sum(value, na.rm = TRUE), .groups = "drop")
  }),

  tar_target(save_parquet, {
    outfile <- file.path("data_processed", paste0("aggregates_", format(Sys.Date(), "%Y_%m"), ".parquet"))
    arrow::write_parquet(aggregates, outfile)
    outfile
  }, format = "file"),

  tar_target(report_file, {
    out <- file.path("reports/output", paste0("monthly_report_", format(Sys.Date(), "%Y_%m"), ".html"))
    rmarkdown::render("reports/monthly_report.Rmd",
                      output_file = out,
                      params = list(aggregates = aggregates, run_date = Sys.Date()))
    out
  }, format = "file")
)
