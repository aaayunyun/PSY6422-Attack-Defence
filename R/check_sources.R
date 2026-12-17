# Optional audit. Run source("R/check_sources.R") from the project root.
# Rebuild the match extract in memory and compare it with the supplied CSV.
# This script does not download or overwrite any files.
library(tidyverse)

# JSON records hold a home club, an away club and a pair of full-time scores.
read_season_json <- function(season) {
  path <- paste0("data/raw/", season, ".json")
  games <- jsonlite::fromJSON(path, simplifyVector = FALSE)$matches
  tibble(
    season = str_replace(season, "-", "/"),
    home = map_chr(games, function(x) x$team1),
    away = map_chr(games, function(x) x$team2),
    home_goals = map_dbl(games, function(x) x$score$ft[[1]]),
    away_goals = map_dbl(games, function(x) x$score$ft[[2]])
  )
}

# 2024/25 lines have optional kickoff time, home v away, then the score.
lines24 <- readLines("data/raw/2024-25.txt", encoding = "UTF-8")
pattern24 <- "^\\s*(?:\\d{2}:\\d{2}\\s+)?(.+?)\\s+v\\s+(.+?)\\s+(\\d+)-(\\d+)"
parts24 <- str_match(lines24, pattern24)
parts24 <- parts24[!is.na(parts24[, 1]), , drop = FALSE]
games24 <- tibble(
  season = "2024/25", home = parts24[, 2], away = parts24[, 3],
  home_goals = as.numeric(parts24[, 4]), away_goals = as.numeric(parts24[, 5])
)

# 2025/26 lines show home, full-time score, (half-time score), then away.
lines25 <- readLines("data/raw/2025-26.txt", encoding = "UTF-8")
pattern25 <- "^\\s*\\d{2}:\\d{2}\\s+(.+?)\\s+(\\d+)-(\\d+)\\s+\\(\\d+-\\d+\\)\\s+(.+?)\\s*$"
parts25 <- str_match(lines25, pattern25)
parts25 <- parts25[!is.na(parts25[, 1]), , drop = FALSE]
games25 <- tibble(
  season = "2025/26", home = parts25[, 2], away = parts25[, 5],
  home_goals = as.numeric(parts25[, 3]), away_goals = as.numeric(parts25[, 4])
)

rebuilt <- bind_rows(
  read_season_json("2021-22"), read_season_json("2022-23"),
  read_season_json("2023-24"), games24, games25
)
saved <- read_csv("data/matches.csv", show_col_types = FALSE)
stopifnot(
  nrow(rebuilt) == 1900, nrow(saved) == 1900,
  all(table(rebuilt$season) == 380), !anyNA(rebuilt),
  identical(names(saved), names(rebuilt)),
  all(saved$season == rebuilt$season), all(saved$home == rebuilt$home),
  all(saved$away == rebuilt$away),
  all(saved$home_goals == rebuilt$home_goals),
  all(saved$away_goals == rebuilt$away_goals)
)
message("Source check passed. All 1,900 rows match the five local files.")
