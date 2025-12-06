library(assertr)

validate_dataset <- function(df) {
  if (nrow(df) == 0) stop("No rows after cleaning — abort")
  if (any(is.na(df$id))) stop("Missing ids present")
  if (any(df$value < 0, na.rm = TRUE)) stop("Negative values found")
  TRUE
}
