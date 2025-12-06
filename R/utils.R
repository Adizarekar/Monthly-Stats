library(logger)

safe_log <- function(msg, ...) {
  tryCatch({
    log_info(msg, ...)
  }, error = function(e) {
    message("Logging failed: ", e$message)
  })
}
