# Attack or defence?

Are Premier League points more closely linked to goals scored or goals conceded? The data cover 1,900 matches from 2021/22 to 2025/26. Each season has 20 clubs, giving 100 rows in the final table. In total, 27 different clubs played in the league over these five seasons.

**Figure 3 is the final visualisation.** The paired dots compare the strength of the two correlations for each season. Figures 1 and 2 show the underlying patterns. Figure 4 illustrates how match results can differ even with identical goal totals.

In 2025/26, the two absolute correlations differed by only 0.008. Leaving out one club at a time changed the result in three of 20 checks. Each of the remaining clubs kept its full season record. All four figures use every match.

## Reproduce the report

1. Extract the full directory and open `AttackDefence.Rproj` in RStudio. Use R 4.1 or newer for the native pipe, plus Quarto.
2. Run `source("check.R")` in the R console. It checks the working directory, data, R version and required packages. It does not install software. If a package is missing, run the installation command it prints and repeat the check.
3. Open `index.qmd` and click **Render**. The terminal equivalent from the project directory is `quarto render index.qmd`. The project uses tidyverse for analysis and plotting, and knitr and rmarkdown for rendering.
4. Open the generated `index.html`. Check that all four figures appear. The same render saves four full-size PNGs under `figures/`. Re-rendering replaces those four outputs. The rounded correlations should be 0.886 and -0.848. The 2023/24 comparison should show 60 points for Manchester United and 49 for Crystal Palace.

The analysis uses R and tidyverse. Use ggplot2 3.4 or newer for the line width setting. The report reads only the local match data. Once the software and packages are installed, no live football data service or API key is needed. The report records R and package versions under Sources and software.

## Files

| File | Role |
|:--|:--|
| `AttackDefence.Rproj` | Opens the project with its root as the working directory. |
| `check.R` | Optional setup checks. The report can render independently. |
| `data/raw/` | Five season files, three JSON and two text. The filenames match the season labels in the links below. |
| `data/matches.csv` | Full-time results extracted from all five files, with the original club names. |
| `R/check_sources.R` | Optional check that rebuilds the extract from the five source files and compares every row with the CSV. |
| `index.qmd` | English report, R analysis, four figures and a check using points after deductions. |
| `style.css` | Local layout, typography and colours for the report. |
| `figures/` | Four charts copied from the preview. Render replaces them with higher resolution PNGs. |
| `index.html` | Self-contained report rendered in RStudio. Open it in a browser or use GitHub Pages. |
| `README.md` | Instructions, source links and data definitions. |

## Optional source check

From the project root, run `source("R/check_sources.R")` to reconstruct all 1,900 rows in memory. The script uses tidyverse and jsonlite. It compares each column in order and leaves the input files unchanged. The report reads the supplied CSV and does not depend on this extra check.

## How to read the figures

1. Goals scored against points for each club and season.
2. Goals conceded against points with the same axes and highlights.
3. Absolute Pearson correlations within each season. The dot plot zooms in on 0.80 to 0.98.
4. Points from one-goal wins, other wins and draws for Manchester United and Crystal Palace in 2023/24. The segments sum to 60 and 49.

## Data dictionary

Each record in the input represents one Premier League match. Season, home and away together form the unique key. The CSV contains a header and no missing values.

| Column | Type | Meaning |
|:--|:--|:--|
| season | Text | Season in YYYY/YY form. The first year is the starting year. |
| home | Text | Home club name. |
| away | Text | Visiting club name. |
| home_goals | Non-negative integer | Home team's full-time goals. |
| away_goals | Non-negative integer | Away team's full-time goals. |

Every match produces two club records. The away club's goals scored equal the home club's goals conceded. A one-goal win means the club scored exactly one more goal than its opponent. This count is a subset of wins. Wins by at least two goals make up the other wins. Each win contributes three points to its category. Each draw contributes one. The total points equal three times wins plus draws. The correlation gap is the absolute Pearson correlation for goals scored minus the absolute Pearson correlation for goals conceded, calculated before rounding.

## Source and preparation

OpenFootball, English Premier League results, 2021/22 through 2025/26. Public-domain data from [football.json](https://github.com/openfootball/football.json) and [england](https://github.com/openfootball/england), accessed 13 December 2026. The links below refer to upstream files which may change. The full source copies were captured as UTF-8 text on 16 December 2026, with local filenames and line endings. The original records do not identify who recorded each match result. The bundled CSV preserves the numbers used here.

For the first three seasons, the extract uses team1, team2 and the two values of score.ft. In 2024/25 the full-time score follows both club names. In 2025/26 it appears between the names. The extract omits half-time scores and scorer details. During rendering, the Quarto code removes trailing FC and shortens AFC Bournemouth to Bournemouth.

The independent check uses the Rec.Sport.Soccer Statistics Foundation (RSSSF) season tables linked below. All wins, draws, losses and goal totals match. Everton and Nottingham Forest had eight and four points deducted respectively in 2023/24. All four figures use points before deductions. The final paragraph on deductions repeats the pooled analysis with official points.

| Season | Match results | Season totals checked against |
|:--|:--|:--|
| 2021/22 | [OpenFootball](https://raw.githubusercontent.com/openfootball/football.json/master/2021-22/en.1.json) | [RSSSF](https://www.rsssf.org/tablese/eng2022.html) |
| 2022/23 | [OpenFootball](https://raw.githubusercontent.com/openfootball/football.json/master/2022-23/en.1.json) | [RSSSF](https://www.rsssf.org/tablese/eng2023.html) |
| 2023/24 | [OpenFootball](https://raw.githubusercontent.com/openfootball/football.json/master/2023-24/en.1.json) | [RSSSF](https://www.rsssf.org/tablese/eng2024.html) |
| 2024/25 | [OpenFootball](https://raw.githubusercontent.com/openfootball/england/master/2024-25/1-premierleague.txt) | [RSSSF](https://www.rsssf.org/tablese/eng2025.html) |
| 2025/26 | [OpenFootball](https://raw.githubusercontent.com/openfootball/england/master/2025-26/1-premierleague.txt) | [RSSSF](https://www.rsssf.org/tablese/eng2026.html) |

## File checksums

SHA-256 checksums for the input snapshots as distributed in this project. Changing line endings changes these values.

- `data/matches.csv`  
  `dfc17eb1110034ea933b8306edcd182cdb4f84067e238cd2d540da0b2916d218`
- `data/raw/2021-22.json`  
  `e532bc67e13f6466b7b6903aae49ab675d4728755c8dbb1bd3042b12945858e0`
- `data/raw/2022-23.json`  
  `73bc0636479b185584772d250d61556ec6e79e8ecb2514dc256fe9204637033f`
- `data/raw/2023-24.json`  
  `b4f239cf2b6af8a76a844e027a10657441746427633fb5263e121e0ca4943ba2`
- `data/raw/2024-25.txt`  
  `6c80314d195a688bbd49517c490541c4ee2d7bc08bcc228aa10729743e309d94`
- `data/raw/2025-26.txt`  
  `f157bdd72b12dedafde8d9dfa8ac11da4ad90cf7ec2691feca080be9472d931d`
