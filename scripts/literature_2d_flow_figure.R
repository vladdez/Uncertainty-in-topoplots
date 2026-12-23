# Figure: flow chart of the 2D review (option B): records found, screened by title and
# abstract, full texts, included publications, with reasons for exclusion (18 Dec 2026).
#   Rscript scripts/literature_2d_flow_figure.R
# Output: figures/print/literature_2d_flow_figure.pdf (full width, 504 pt); supplement
# Figure S1 (fig:lit-flow), on one page with Table S2. Layout and drawing: scripts/flow_chart.R.
#
# Data, all counts computed here so the chart follows the screening:
# - data/literature_2d_candidates.csv: one line per record found. first_pass "exclude" =
#   excluded from title and abstract; "already screened", "screened: ..." = full text read;
#   "full text" = full text still to screen; "open question" = waits for decision 13 (R3);
#   "not retrieved" = no full text found (PRISMA 2020 "reports not retrieved", decision of 18 Dec);
#   "screened: report" = another report of an included study (PRISMA 2020 "reports of included
#   studies"; Silva 2020, decision of 21 Dec), shown under Included, not as an exclusion.
# - data/literature_2d_screening.csv: full-text decisions, one line per study; a publication
#   is included if one of its studies is. Five keys differ from the candidate list (e.g.
#   preston2022 vs preston2022communicating); the counts are checked against each other.
# - Rules R1-R6: Table S2 (supplement, tab:lit-criteria).

source("scripts/analysis_setup.R")

cand <- read.csv(project_path("data", "literature_2d_candidates.csv"), encoding = "UTF-8")
scr <- read.csv(project_path("data", "literature_2d_screening.csv"), encoding = "UTF-8")
stopifnot(!duplicated(cand$key),
          cand$first_pass %in% c("exclude", "already screened", "screened: include",
                                 "screened: exclude", "screened: report", "full text", "open question",
                                 "not retrieved"))

## Counts ------------------------------------------------------------------------
# Sources: reference lists of the four reviews first (Kinkeldey 2017 since 22 Dec 2026), then papers citing Hullman et al.
# 2019, then everything else (web searches, earlier selection, one citation chain).
reviews <- grepl("(^|; )(Hullman 2019|Kinkeldey 2014|Kinkeldey 2017|Tennant & Randall 2025)", cand$source)
citing <- !reviews & grepl("cites Hullman 2019", cand$source)
found <- c(reviews = sum(reviews), citing = sum(citing), other = sum(!reviews & !citing))

title_out <- cand[cand$first_pass == "exclude", ]
title_out$why <- ifelse(title_out$rule == "", "none", title_out$rule)
n_full <- sum(cand$first_pass != "exclude")
pending <- c(full_text = sum(cand$first_pass == "full text"),
             decision = sum(cand$first_pass == "open question"))
n_not_retrieved <- sum(cand$first_pass == "not retrieved")

pub <- tapply(scr$selection, scr$key, function(s) {
  if (any(s == "include")) "include" else paste(sort(unique(s)), collapse = " and ")
})
n_assessed <- length(pub)
n_included <- sum(pub == "include")
n_studies <- sum(scr$selection == "include")
n_reports <- sum(pub == "report")
full_out <- table(pub[!pub %in% c("include", "report")])
screened <- grepl("screened", cand$first_pass)
# Both files must agree on how many full texts were read; the candidate list marks the
# newer decisions itself ("screened: include" / "exclude"), which must not outnumber the log.
stopifnot(n_assessed == sum(screened),
          sum(cand$first_pass == "screened: include") <= n_included,
          sum(cand$first_pass == "screened: exclude") <= sum(!pub %in% c("include", "report")),
          sum(cand$first_pass == "screened: report") == n_reports,
          n_full == n_assessed + sum(pending) + n_not_retrieved,
          sum(found) == nrow(cand))

## Labels ------------------------------------------------------------------------
rule_text <- c(
  none = "No comparison of uncertainty encodings for 2D data",
  R1 = "R1: no peer-reviewed full text in English",
  R2 = "R2: no task performance or ratings",
  R3 = "R3: fewer than two encodings of value and uncertainty",
  R4 = "R4: comparing encodings not a main aim",
  R6 = "R6: no 2D data",
  "R2 and R6" = "R2 and R6",
  "R3 and R6" = "R3 and R6",
  "R3 and R5" = "R3 and R5",
  "R2 and R3" = "R2 and R3",
  "R3 and R4" = "R3 and R4")
reasons <- function(counts) {
  counts <- counts[order(-counts, names(counts))]
  # The reason without a rule goes first, then rules by count.
  counts <- counts[order(names(counts) != "none")]
  stopifnot(names(counts) %in% names(rule_text))
  paste0(rule_text[names(counts)], ": ", counts)
}
fmt <- function(x) format(x, big.mark = ",")

boxes <- list(
  found = c(paste0("Records found: ", fmt(nrow(cand))),
            paste0("Reference lists of four reviews: ", found[["reviews"]]),
            paste0("Papers citing Hullman et al. 2019: ", found[["citing"]]),
            paste0("Web search: ", found[["other"]])),
  full = paste0("Full texts sought: ", n_full),
  assessed = paste0("Full texts assessed: ", n_assessed),
  included = c(paste0("Included: ", n_included, " publications"),
               paste0("with ", n_studies, " studies"),
               if (n_reports > 0)
                 paste0("and ", n_reports, " further report", if (n_reports > 1) "s", " of these studies")),
  title_out = c(paste0("Excluded by title and abstract: ", sum(nrow(title_out))),
                reasons(table(title_out$why))),
  # Beside "Full texts sought", as in PRISMA 2020. Publications still waiting are listed
  # under their own heading while there are any; at zero the heading disappears.
  sought_out = c(paste0("Full texts not retrieved: ", n_not_retrieved),
                 if (sum(pending) > 0)
                   c("", paste0("Not yet assessed: ", sum(pending)),
                     if (pending[["decision"]] > 0)
                       c(paste0("Full text still to screen: ", pending[["full_text"]]),
                         paste0("Waiting for a decision on R3: ", pending[["decision"]])))),
  full_out = c(paste0("Excluded after reading the full text: ", sum(full_out)),
               reasons(full_out)))

## Drawing (scripts/flow_chart.R) ---------------------------------------------
source("scripts/flow_chart.R")
bottom <- draw_flow(boxes, project_path("figures", "print", "literature_2d_flow_figure.pdf"))
cat("found:", nrow(cand), " title/abstract out:", nrow(title_out), " full texts:", n_full,
    " assessed:", n_assessed, " pending:", sum(pending), " included:", n_included,
    "publications,", n_studies, "studies  height:", bottom, "pt\n")
