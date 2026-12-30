# Figure: flow chart of the 2D review (option B): records found, screened by title and
# abstract, full texts, included publications, with reasons for exclusion (18 Dec 2026).
#   Rscript scripts/literature_2d_flow_figure.R
# Output: figures/print/literature_2d_flow_figure.pdf (one column, 246 pt); supplement
# Figure S1 (fig:lit-flow), beside Figure S2 under Table S2. Layout and drawing: scripts/flow_chart.R.
#
# Data, all counts computed here so the chart follows the screening:
# - data/literature_2d_candidates.csv: one line per record found. first_pass "exclude" =
#   excluded from title and abstract; "already screened", "screened: ..." = full text read;
#   "full text" = full text still to screen; "open question" = waits for decision 13 (R3);
#   "not retrieved" = no full text found (PRISMA 2020 "reports not retrieved", decision of 18 Dec);
#   "screened: report" = another report of an included study (Silva 2020 = Srabanti 2022,
#   decision of 21 Dec): one study, one record, so it is left out of all counts (30 Dec 2026).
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

# Two reports of one study count as one record, the included one.
reports <- c(candidates = sum(cand$first_pass == "screened: report"),
             screening = sum(scr$selection == "report"))
stopifnot(reports[["candidates"]] == reports[["screening"]])
cand <- cand[cand$first_pass != "screened: report", ]
scr <- scr[scr$selection != "report", ]

## Counts ------------------------------------------------------------------------
# Sources: reference lists of the four reviews first (Kinkeldey 2017 since 22 Dec 2026), then papers citing Hullman et al.
# 2019, then papers already cited in the paper (25 Dec 2026), then everything else (web
# searches, earlier selection, one citation chain).
reviews <- grepl("(^|; )(Hullman 2019|Kinkeldey 2014|Kinkeldey 2017|Tennant & Randall 2025)", cand$source)
citing <- !reviews & grepl("cites Hullman 2019", cand$source)
cited <- cand$source == "already cited"
found <- c(reviews = sum(reviews), citing = sum(citing), cited = sum(cited),
           other = sum(!reviews & !citing & !cited))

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
full_out <- table(pub[pub != "include"])
screened <- grepl("screened", cand$first_pass)
# Both files must agree on how many full texts were read; the candidate list marks the
# newer decisions itself ("screened: include" / "exclude"), which must not outnumber the log.
stopifnot(n_assessed == sum(screened),
          sum(cand$first_pass == "screened: include") <= n_included,
          sum(cand$first_pass == "screened: exclude") <= sum(pub != "include"),
          n_assessed == n_included + sum(full_out),
          n_full == n_assessed + sum(pending) + n_not_retrieved,
          sum(found) == nrow(cand))

## Labels ------------------------------------------------------------------------
# Rule codes only: Table S2 explains them right above the chart (23 Dec 2026). A publication
# that failed two rules counts once, under "Two rules".
rule_text <- c(none = "Off topic", R1 = "R1", R2 = "R2", R3 = "R3", R4 = "R4", R5 = "R5",
               R6 = "R6", several = "Two rules")
reasons <- function(counts) {
  names(counts)[grepl(" and ", names(counts))] <- "several"
  counts <- tapply(as.vector(counts), names(counts), sum)
  counts <- counts[order(-counts, names(counts))]
  # Off topic first, then rules by count, the publications that failed two rules last.
  counts <- counts[order(names(counts) != "none", names(counts) == "several")]
  stopifnot(names(counts) %in% names(rule_text))
  paste0(rule_text[names(counts)], ": ", counts)
}
fmt <- function(x) format(x, big.mark = ",")

boxes <- list(
  found = c(paste0("Records found: ", fmt(nrow(cand))),
            paste0("From four reviews: ", found[["reviews"]]),
            paste0("Citing Hullman et al.: ", found[["citing"]]),
            paste0("Web search: ", found[["other"]]),
            paste0("Already cited: ", found[["cited"]])),
  full = paste0("Full texts sought: ", n_full),
  assessed = paste0("Full texts assessed: ", n_assessed),
  included = c(paste0("Included: ", n_included, " publications"),
               paste0("with ", n_studies, " studies")),
  title_out = c(paste0("Excluded by title, abstract: ", sum(nrow(title_out))),
                reasons(table(title_out$why))),
  # Beside "Full texts sought", as in PRISMA 2020. Publications still waiting are listed
  # under their own heading while there are any; at zero the heading disappears.
  sought_out = c(paste0("Full texts not retrieved: ", n_not_retrieved),
                 if (sum(pending) > 0)
                   c("", paste0("Not yet assessed: ", sum(pending)),
                     if (pending[["decision"]] > 0)
                       c(paste0("Full text still to screen: ", pending[["full_text"]]),
                         paste0("Waiting for a decision on R3: ", pending[["decision"]])))),
  full_out = c(paste0("Excluded after full text: ", sum(full_out)),
               reasons(full_out)))

## Drawing (scripts/flow_chart.R) ---------------------------------------------
source("scripts/flow_chart.R")
# One column (246 pt), beside Figure S2 under Table S2 (23 Dec 2026).
bottom <- draw_flow(boxes, project_path("figures", "print", "literature_2d_flow_figure.pdf"),
                    width = "column", arrow_len = 14)
cat("found:", nrow(cand), " title/abstract out:", nrow(title_out), " full texts:", n_full,
    " assessed:", n_assessed, " pending:", sum(pending), " included:", n_included,
    "publications,", n_studies, "studies  height:", bottom, "pt\n")
