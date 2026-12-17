# Run with source("check.R") in the RStudio console.
# This checks the project without installing anything or changing your files.

if (!file.exists("index.qmd") || !file.exists("data/matches.csv")) {
  stop("Extract the full ZIP and open AttackDefence.Rproj before running this check.")
}

message("R version: ", getRversion())
if (getRversion() < "4.1.0") {
  stop("The report uses the |> pipe. It needs R 4.1 or newer.")
}

# Use base R here so the checks work even before tidyverse is installed.
scores <- read.csv("data/matches.csv")
stopifnot(
  identical(names(scores), c("season", "home", "away", "home_goals", "away_goals")),
  nrow(scores) == 1900,
  !anyNA(scores),
  all(scores$home != scores$away),
  !anyDuplicated(scores[c("season", "home", "away")]),
  length(unique(scores$season)) == 5,
  all(table(scores$season) == 380)
)
message("Data OK: 1,900 matches, 5 seasons, 380 matches each.")

packages <- c("tidyverse", "knitr", "rmarkdown")
missing_packages <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]

if (length(missing_packages) > 0) {
  message("Run this line in the Console, then repeat the check:")
  message('install.packages(c("', paste(missing_packages, collapse = '", "'), '"))')
} else {
  message("Packages OK. Open index.qmd and click Render.")
}

if (requireNamespace("ggplot2", quietly = TRUE) && packageVersion("ggplot2") < "3.4.0") {
  message("Update ggplot2 with install.packages(\"ggplot2\") and restart R before rendering.")
}

if (!nzchar(Sys.which("quarto"))) {
  message("Quarto is not on PATH. RStudio may still provide its own Render button.")
}
