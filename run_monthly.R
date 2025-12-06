#!/usr/bin/env Rscript
options(width = 120)

library(logger)
log_appender(appender_tee("logs/monthly_run.log"))
log_info("Monthly run started: {Sys.time()}")

library(yaml)
config <- yaml::read_yaml("config/config.yml")

library(targets)
tar_make(script = "_targets.R", callr_function = NULL)

rmarkdown::render("reports/monthly_report.Rmd",
                  output_file = file.path("reports/output",
                                          paste0("monthly_report_", format(Sys.Date(), "%Y_%m"), ".html")),
                  params = list(run_date = Sys.Date(), config = config))

log_info("Monthly run finished: {Sys.time()}")
