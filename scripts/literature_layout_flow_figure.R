# Figure: flow chart of the search for studies comparing juxtaposed and superimposed maps
# (supplement, next to Table S5, tab:layout-criteria; 18 Dec 2026).
#   Rscript scripts/literature_layout_flow_figure.R
# Output: figures/print/literature_layout_flow_figure.pdf (full width, 504 pt).
#
# Data: data/literature_layout_candidates.csv, one line per publication, rebuilt on 18 Dec
# from the search of 3 Dec (todo/DONE/DONE-juxtaposed-superimposed-literature.md: 44 web
# searches, 24 numbered candidates and those "checked, not included"), the papers already
# cited, two from the 2D review, and "Papers checked and left out" in
# llm-wiki/claim-audits/table-layout.md.
# - basis: "abstract" = decided from the abstract or a secondary source; "full text",
#   "full text (in part)" and "full text (layout words)" = full text read or searched;
#   "none" = no full text found.
# - selection: include, C1-C5 (Table S5), "not retrieved", or "to check".
# - The included publications must be exactly those in literature_layout.csv and
#   literature_ratings.csv (Figures S6 and S7).

source("scripts/analysis_setup.R")
source("scripts/flow_chart.R")

cand <- read.csv(project_path("data", "literature_layout_candidates.csv"), encoding = "UTF-8")
fig_keys <- unique(c(read.csv(project_path("data", "literature_layout.csv"), encoding = "UTF-8")$key,
                     read.csv(project_path("data", "literature_ratings.csv"), encoding = "UTF-8")$key))
stopifnot(!duplicated(cand$key),
          cand$source %in% c("web search 3 Dec", "already cited", "2D review"),
          cand$basis %in% c("abstract", "full text", "full text (in part)",
                            "full text (layout words)", "none"),
          cand$selection %in% c("include", paste0("C", 1:5), "not retrieved", "to check"),
          setequal(cand$key[cand$selection == "include"], fig_keys),
          cand$basis[cand$selection == "not retrieved"] == "none",
          cand$basis[cand$selection == "include"] != "abstract")

## Counts ------------------------------------------------------------------------
found <- table(factor(cand$source, c("web search 3 Dec", "already cited", "2D review")))
by_abstract <- cand$basis == "abstract" & cand$selection != "to check"
title_out <- table(cand$selection[by_abstract])
sought <- cand[!by_abstract, ]
n_not_retrieved <- sum(sought$selection == "not retrieved")
n_pending <- sum(sought$selection == "to check")
assessed <- sought[!sought$selection %in% c("not retrieved", "to check"), ]
full_out <- table(assessed$selection[assessed$selection != "include"])
n_included <- sum(assessed$selection == "include")
stopifnot(nrow(sought) == nrow(assessed) + n_not_retrieved + n_pending,
          sum(found) == sum(title_out) + nrow(sought))

## Labels ------------------------------------------------------------------------
rule_text <- c(
  C1 = "C1: no peer-reviewed full text in English",
  C2 = "C2: no task performance or ratings",
  C3 = "C3: not the same kind of data in juxtaposed and superimposed maps",
  C4 = "C4: no comparison of the two layouts",
  C5 = "C5: no 2D data with uncertainty or two variables")
reasons <- function(counts) {
  counts <- counts[order(-counts, names(counts))]
  stopifnot(names(counts) %in% names(rule_text))
  paste0(rule_text[names(counts)], ": ", counts)
}

boxes <- list(
  found = c(paste0("Records found: ", sum(found)),
            paste0("Web search: ", found[["web search 3 Dec"]]),
            paste0("Already cited in the paper: ", found[["already cited"]]),
            paste0("From the 2D review: ", found[["2D review"]])),
  full = paste0("Full texts sought: ", nrow(sought)),
  assessed = paste0("Full texts assessed: ", nrow(assessed)),
  included = paste0("Included: ", n_included, " publications"),
  title_out = c(paste0("Excluded by abstract: ", sum(title_out)), reasons(title_out)),
  sought_out = c(paste0("Full texts not retrieved: ", n_not_retrieved),
                 if (n_pending > 0) c("", paste0("Not yet assessed: ", n_pending))),
  full_out = c(paste0("Excluded after reading the full text: ", sum(full_out)),
               reasons(full_out)))

bottom <- draw_flow(boxes, project_path("figures", "print", "literature_layout_flow_figure.pdf"))
cat("found:", sum(found), " by abstract out:", sum(title_out), " sought:", nrow(sought),
    " not retrieved:", n_not_retrieved, " pending:", n_pending, " assessed:", nrow(assessed),
    " included:", n_included, " height:", bottom, "pt\n")
