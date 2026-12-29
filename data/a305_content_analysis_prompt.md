# A305 qualitative content-analysis prompt

**Models used:** OpenAI GPT-5.6 Sol (`gpt-5.6-sol`, via Codex), Anthropic
Claude Opus 5.5 (`claude-opus-5-5`) and Claude Opus 5.6 (`claude-opus-5-6`).

Analyze the open-ended responses to survey item `A305_01`, which contains
participants' feedback about the uncertainty visualizations used in the study.
Exclude missing, blank, and non-substantive responses.

For each eligible response:

1. Divide the response into evaluative meaning units. Each meaning unit should
   express one coherent evaluation of a visualization or visual-encoding
   feature. If a sentence evaluates different visualizations or different
   aspects of a visualization, split it into separate meaning units.
2. Retain the participant's wording as closely as possible in the `Meaning
   unit` field. Do not improve, paraphrase, or correct the wording merely for
   style. Enclose the retained wording in parentheses and quotation marks.
3. Assign each meaning unit to the visualization it evaluates, using only one
   of these labels:
   - `Basic`
   - `Adjacent`
   - `Bivariate corner`
   - `Bivariate range`
   - `Confidence interval`
   - `Uncertainty markers`
   - `Animation`
   - `General bivariates`
4. Use `General bivariates` only when the response evaluates bivariate plots in
   general and does not identify the corner or range variant. Do not infer a
   specific variant when the participant has not identified one.
5. Assign one primary theme to each meaning unit using only the codebook below.
   Use the theme that best represents the main focus of the unit. Do not create
   new themes.
6. Assign an evaluation intensity to every included meaning unit:
   - `-2`: strongly negative
   - `-1`: negative
   - `0`: neutral or mixed
   - `+1`: positive
   - `+2`: strongly positive
7. Code the expressed strength of the evaluation, not the presumed importance
   of the topic. Do not infer sentiment that is not supported by the text.
8. Exclude proposed redesigns or suggestions that do not evaluate a displayed
   visualization. If a redesign or suggestion also expresses an evaluation,
   include only the evaluative meaning unit and code its intensity.
9. Preserve ambiguity where necessary. Do not infer a visualization, variant,
   theme, or evaluation that is not supported by the participant's response.
10. Produce one row per meaning unit with exactly these columns, in this order:
    `ID`, `Visualization`, `Meaning unit`, `Theme`, and
    `Evaluation intensity`.
11. Preserve all previously coded rows unchanged when updating an existing
    analysis. Add only uncoded responses or participants, sort the completed
    table by participant `ID`, and report the number of added meaning units,
    total meaning units, and unique participants.

Theme codebook:

- `Accessibility`: usability across color vision, devices, or other viewer
  needs.
- `Aesthetics`: visual attractiveness, cleanliness, or perceived ugliness.
- `Information integration`: how well multiple quantities are combined without
  obscuring one another.
- `Informativeness`: amount or usefulness of information communicated.
- `Interpretability`: ease or difficulty of understanding what the
  visualization means.
- `Learnability`: whether interpretation becomes easier with exposure or
  practice.
- `Legend/color mapping`: clarity and intuitiveness of colors, scales, and
  their legends.
- `Medium compatibility`: suitability for print, papers, presentations,
  screens, or animation.
- `Preference`: an explicit choice, ranking, liking, or dislike.
- `Reading effort`: time, attention, or cognitive effort required to extract
  information.
- `SNR visibility`: how clearly signal-to-noise ratio or uncertainty can be
  identified.
- `Space/scalability`: figure size, visual density, or ability to accommodate
  multiple plots.
- `Task suitability`: usefulness for a particular analytical or comparison
  task.

Themes added on 26 December 2026, after the first coding with the 13 themes above. The 12
matching rows were moved to them by `scripts/recode_a305_new_themes.R`:

- `Mistaken for time course`: whether the animation is mistaken for voltage
  changing over time, instead of possible outcomes at one time point.
- `Wrong scale direction`: whether the uncertainty scale runs the wrong way, so that
  unreliable regions stand out instead of reliable ones.

Labels changed on 27 December 2026, after the coding; the text above keeps the wording that
the models were given:

- Visualization `Uncertainty markers` is now `Marker size`.
- Theme `Accessibility` is now `Color blindness accessibility`: whether people with color
  blindness can read the visualization. Three of its ten rows were about how easy the
  visualization is to understand and moved to `Interpretability`
  (`scripts/recode_a305_color_blindness.R`).

- Theme `Space/scalability` is now `Space on the page`: how much space the design needs in a
  paper or figure. Comments about crowded maps, here and in other themes, moved to a new theme
  `Visual clutter`: whether too much is drawn inside one map. One unit moved to
  `General bivariates` and one unclear unit was removed (`scripts/recode_a305_space_clutter.R`).
- Theme `Information integration` is now `Voltage and SE both visible`: whether voltage and SE
  can both be seen, without one hiding the other. One unit moved to `Visual clutter`
  (`scripts/recode_a305_voltage_se.R`).
- Themes `Interpretability`, `Informativeness` and `Task suitability` are now
  `Easy to understand`, `Enough information` and `Usefulness`. `Usefulness` also covers
  usefulness in general, so three units moved there from `Informativeness`
  (`scripts/recode_a305_plain_names.R`).
- Theme `Legend/color mapping` is now `Colors easy to read`: whether the colors can be told apart and it is
  clear what they mean, including the legend (`scripts/recode_a305_clear_colors.R`).
- If a comment names the reason why a design is easy or hard, the reason is coded.
  `Easy to understand` and `Reading effort` are for comments without a reason. Nine units were
  moved (`scripts/recode_a305_reasons.R`).
- Theme `Wrong scale direction` is now `Confusing scale direction`
  (`scripts/recode_a305_scale_direction.R`).
- The intensity of case 381 was changed from +1 to -1 (`scripts/recode_a305_case_381.R`).
- All codes were checked again against the full responses: units on bivariate maps in general
  recoded to `General bivariates`, missed units added, and units that name no design, are only
  suggestions or were misread removed (`scripts/recode_a305_audit.R`). Suggestions are listed in
  `data/a305_suggestions.csv`; `data/a305_details.csv` records sub-reasons counted in the paper.
- Case 1157 was recoded to `General bivariates` (`scripts/recode_a305_case_1157.R`). In the
  paper's figure and counts, `General bivariates` comments count for both bivariate maps.

Read the responses from `A305_01` in `data/data_uncertain_topoplots_deidentified.csv`. Save the
completed table to the `A305 content analysis` worksheet in
`data/a305_content_analysis.xlsx`.
