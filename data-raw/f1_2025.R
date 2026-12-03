## Pulls 2025 F1 race results and qualifying from the Jolpica F1 API
## and saves them as the f1_2025 dataset.

library(jsonlite)

# Download one URL. If the API says "too many requests", wait and try again.
get_json <- function(url) {
  for (attempt in 1:5) {
    out <- tryCatch(fromJSON(url), error = function(e) NULL)
    if (!is.null(out)) return(out)
    message("Blocked on attempt ", attempt, ", waiting 15 seconds...")
    Sys.sleep(15)
  }
  stop("Could not download ", url)
}

base <- "https://api.jolpi.ca/ergast/f1/2025"
rows <- list()

for (r in 1:24) {
  res <- get_json(paste0(base, "/", r, "/results.json"))$MRData$RaceTable$Races
  Sys.sleep(2)
  q   <- get_json(paste0(base, "/", r, "/qualifying.json"))$MRData$RaceTable$Races
  Sys.sleep(2)

  x  <- res$Results[[1]]
  qx <- q$QualifyingResults[[1]]

  df <- data.frame(round  = r,
                   race   = res$raceName,
                   date   = as.Date(res$date),
                   driver = x$Driver$code,
                   team   = x$Constructor$name,
                   grid   = as.numeric(x$grid),
                   finish = as.numeric(x$position),
                   points = as.numeric(x$points),
                   status = x$status)
  df$quali <- as.numeric(qx$position[match(df$driver, qx$Driver$code)])
  rows[[r]] <- df
  message("Got round ", r)
}

f1_2025 <- do.call(rbind, rows)
f1_2025$grid[f1_2025$grid == 0] <- NA   # grid 0 means a pit lane start
usethis::use_data(f1_2025, overwrite = TRUE)
