# PLAN: Complex paper cases

Started 21 Dec 2026 (you: “put all complex paper cases in a separate plan”). One place for every paper
whose screening, coding or use in the text is a judgment call. Each case gives the question, the evidence,
a recommendation and your decision. Decided cases stay at the end as a record.

Sources: the [2D review plan](PLAN-2d-uncertainty-review.md), the [layout plan](PLAN-juxtaposed-superimposed-uncertainty.md),
the [daily todo](21-Dec-2026.md), and the line-by-line check of the six cited 2D papers against their wiki
records (21 Dec). Evidence: `llm-wiki/evidence/<key>.md`, the claim audits
[table-1-setting.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1-setting.md) and
[table-layout.md](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-layout.md). Page numbers are PDF pages.

## Open: screening (2D review, R1–R6)

### 1. Geshvadi 2025 — does uncertainty about position pass R3?

- **Case.** Study 2 (n = 9): 2D MRI slices with registration uncertainty (how far the tumour outline may be
  off), nine display modes; participants chose combinations, counts only. Study 1 (n = 15) fails R5: ratings
  reported for the top method only.
- **Question.** Is uncertainty about a position “a value and its uncertainty” (R3)? Liu 2016 and the other
  hurricane-track papers were excluded under R3.
- **Material.** [difficult-cases.pdf](2d-papers-overview/difficult-cases.pdf) (question page, two pages per paper).
- **If included.** Study 2 enters Figure S4 as one untested question (the display each player chose).
- **Your decision:**

### 2. Zhang, Blok & Tang 2008 — R3 and R5

- **Case.** Animated symbols for uncertainty and fuzziness in Dutch planning maps; 9 participants. Downloaded
  from ISPRS (21 Dec); it is the paper Kinkeldey 2014 lists.
- **Question.** Same R3 question as Geshvadi. But it fails R5 either way: Table 3 never says which animated
  symbol each numbered approach is.
- **Recommendation.** Exclude under R5.
- **Your decision:**

### 3. Clive 2023 — R4 and R5 still to check (Claude)

- **Case.** Weather outlooks (n = 417): weather type (hue or text) plus confidence (20/40/60 %), as text or
  saturation.
- **Decided.** Passes R3 (you, 21 Dec).
- **Next.** Claude checks R4 and R5, then codes it in the outcomes file; Figures S1–S4, Table S2, §2.2 and
  Table 1 follow.

### 4. 67 or 68 publications read in full?

- **Case.** Figure S1 counts 68 full texts assessed (Silva 2020 included, as a further report of Srabanti 2022),
  but §2.2 (`journal.typ:232`) and the Table S2 caption (`supplement.typ:233`) say 67.
- **Recommendation.** 68 in both.
- **Your decision:**

## Open: coding and figures

### 5. Confidence in one’s own answers and response times — an unwritten rule

- **Case.** We leave out, for every paper, confidence in one’s own answers (Gebauer, Srabanti, Leitner,
  Ristovski, Schneider) and response times (Gebauer, Srabanti, Kubíček, Ristovski, Islam). Example: Gebauer
  asked “how confident are you in your answer?” (1–5) after each task; confidence was higher with the glyphs
  (p = .009). It rates one’s own answer, not the display, so it is not in Figure S4. Only Schneider’s
  screening row says so.
- **Recommendation.** One sentence in the Figure S4 caption, optionally S3: “Confidence in one’s own answers
  and response times are not counted.”
- **Your decision:**

### 6. Courteille 2025 — map size and “domain-trained”

- **Map size.** Participants chose between S (soil map with a separate uncertainty map beside it) and D (one
  soil map with grey dots). S was preferred (ANOVA on map Elo scores, p = 1.6e-13, printed only in Fig. 7). But
  S filled the full screen width and D half of it; the authors name the small dots as one reason they were hard
  to read (p. 11). Figure S8 counts it as a tested win for two maps.
  - Recommendation: a note to L69 in `table-layout.md`, and a footnote in Figure S8: “In Courteille et al., the
    two maps together were twice as wide as the single map.”
  - Your decision:
- **Domain-trained (Table 1).** Geomaticians, urban planners, consultants and researchers (p. 4); 25% in
  research institutes or universities, 19 of the 57 without a workplace were students (p. 6). Judgment; the
  paper does not contradict it. Recommendation: keep, add the shares to P32 in `table-1-setting.md`.

### 7. Ristovski 2019 — “juxtaposed”, Section 4 and Table 1

- **Two images.** We code the mean image and the SD image as juxtaposed. Fig. 11 shows them side by side, but
  the text twice says users “needed to switch between two images” (pp. 9, 11) — possibly one at a time
  (toggling). The one-map design also changes the encoding (ring glyphs, not colour).
  - Recommendation: a note to S26 in `table-layout.md`, and a footnote in Figures S7 and S8: “In Ristovski et al.
    the two images stand side by side (their Fig. 11), but the text says users switched between them; the
    single map used ring glyphs.”
  - Your decision:
- **Section 4 sentence** (`journal.typ:440–441`): “Juxtaposed maps were more often better for reading the value
  or the uncertainty alone, superimposed maps when a task needed both.” Still true by count, but Ristovski goes
  the other way three times (one map better once for the value, twice for the uncertainty). “More often” already
  allows exceptions.
  - Recommendation: leave it; optionally “more often, though not always”.
  - Your decision:
- **Table 1.** Coded 2D continuous (2D slices of a 3D simulation), not 3D; the 8 participants without expertise
  as Lay (“computer science or mathematics background … no respective expertise”, p. 9; as Gebauer), the 4
  simulation experts as Domain-trained. Audit rows D31, P36–P38.
  - Recommendation: keep.
  - Your decision:

### 8. Table 1 — provisional classifications

- MacEachren 1998 as students (recruited from the university community only); Viard 2011 as students and
  domain-trained; Senaratne 2012 as domain-trained;
  [details](../The%20Art%20of%20Uncertain%20Topoplots/llm-wiki/claim-audits/table-1-setting.md#to-decide).
  Recommendation: keep all three. Your decision:
- Blenkinsop 2000 as discrete 2D data. Your decision:

### 9. Judgment calls to confirm (recommendation: keep as coded)

- **Gebauer 2019.** Table 1 “Lay people”: the paper says only “no experience in uncertainty/ensemble
  visualization”, mostly aged 22–26; occupation not given. R1: a Eurographics workshop paper, peer review not
  stated (add “Eurographics workshop” to the reason).
- **Srabanti 2022.** Table 1 “Lay people”: all had at least a bachelor’s degree and an undergraduate statistics
  course; 49 of 78 report statistics experience. Silva 2020 as an earlier report is our judgment (same authors,
  displays and tasks; Srabanti does not cite Silva).
- **Leitner 2000.** Lighter and darker value pooled as “lightness” (one row holds the best and the worst map);
  wetland classes coded as discrete 2D data, like Evans (D23).
- **Islam 2024.** NASA-TLX workload not coded (no subscale significant; no other included paper reports
  workload). Optional row.

### 10. Correll 2018 in §§7.2 and 7.4

- You suggested dropping it. §7 does not cite Correll now, so dropping needs no edit. Correll 2018 stays in §2
  (`journal.typ:247`), Table 1 and §4 (value-suppressing uncertainty palettes, which our design builds on); it
  meets R1–R6 and C1–C5, so it stays in Figures S2–S4 and S7.
- Your decision: drop only this item?

## Open: sources

### 11. Cheong 2016 — accepted manuscript

- Replace with the published version before citing it.

### 12. Kinkeldey 2014 — PDF changed

- `papers/uncertainty-methods/kinkeldey2014assess.pdf` differs from the version the wiki record was written for
  (`catalog/status.md`: review_required; the change predates 21 Dec). Claude: compare the two versions, review the
  record, then `mark-reviewed kinkeldey2014assess`.

## Decided (record)

| Paper | Case | Decision |
|---|---|---|
| Silva 2020 | Separate study or earlier report of Srabanti 2022? | Earlier report; logged, not counted (Figure S1: “1 further report”) (you, 21 Dec) |
| Peña-Araya 2020 | Layout comparison, C3/C5 | Excluded under C3: each design shows both variables in one symbol, no uncertainty (you, 21 Dec) |
| Islam 2024 | Accuracy “significant”, but the authors’ left-tailed test was not rejected | Open dot in Figure S3 (you, 21 Dec; Fixed figures V41) |
| Ristovski 2019 | C3: each layout on a different data set | Kept; C3 reads “the same kind of data”, footnote in Table S5, Section 4 wording (you, 21 Dec; V42) |
| Clive 2023 | Confidence as probability (R3)? | Passes R3 (you, 21 Dec); R4/R5 open (case 3) |
| Calvo 2022 | R3 | Excluded under R3 (you, 21 Dec) |
| Korporaal 2020 | R5 | Excluded under R5 (you, 21 Dec) |
| Wainer & Francolini 1980 | Misprint in the last row of Table 5 | Recovered from Tables 7 and 8 (17 Dec; Fixed figures V40) |

## Not cases, but noted in the wiki records

Contradictions inside the papers, recorded as scope notes; nothing to change in our coding: Gebauer’s
conclusion vs its results; Islam’s inverted tests and wrong citation numbers; Leitner’s text claims more
significant pairs than its Table 1; Srabanti’s Discussion claims speed results its Results do not report;
Ristovski’s two p-values for one comparison (.0006 and .7); Courteille’s Tukey letters vs its text.
