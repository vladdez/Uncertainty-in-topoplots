# Review of Supplement Section 4, "Data quality"

27 December 2026. Text reviewed: `supplement.typ`, lines 719–861 (PDF page 11).

Section 4 has five factual or overclaimed statements, five unclear passages, three repetitions and three grammar problems. Ticked points are fixed in `supplement.typ`. Line numbers refer to the version before the fixes.

Checked against: the de-identified survey data (153 participants, 3,213 Task 1 trials), `pages/task1.qmd`, `pages/quality.qmd`, `journal.typ` and the text of Leiner (2019).

## Wrong

- [x] **1. "Target image" is the wrong term** (lines 729, 763, 794–803, 821–824, 856–858)
  - Problem: in the main paper, the target is the rainbow map at the top of Fig. 3a. MMN_19 and MMN_29 are correct answer options shown below it.
  - Fix: use "stimulus" or "correct map". Table label: "Task 1 stimuli that participants got wrong more often than right".
- [x] **2. "No participant or trial was excluded" conflicts with Section 6.1** (lines 732–734, 769)
  - Problem: the completion-time analysis excludes trial pages longer than 3 minutes.
  - Fix: "No participant or trial was excluded because of these checks."
- [x] **3. "They add noise but do not favor any visualization" is too strong** (line 807)
  - Problem: on these 220 trials, raw accuracy was lowest for the basic topoplot (33%; others 39–52%). Without the trials, all six differences shift against the uncertainty designs (Table S8).
  - Fix: delete the claim and keep the count of 27–36 trials per visualization.
- [x] **4. Leiner is misquoted** (lines 784–786)
  - Problem: Leiner writes "facts or knowledge", not "knowledge or skill". Applying this to our tasks is our own argument.
  - Fix: "Leiner [38] warns that speed does not indicate carelessness when a questionnaire asks for facts or knowledge, because experts answer faster. The same may hold for our tasks, so we treated the flag only as a hint."
- [x] **5. "Still no visualization differed" is too strong** (lines 725–726, 821–822)
  - Problem: a non-significant result does not show that there is no difference. Bivariate range is at *p* = .059 in the refit.
  - Fix for Section 4.3: "still no comparison with the basic topoplot was significant".
  - Fix for the opening: "Leaving out doubtful data did not change which comparisons with the basic topoplot were significant, either in the ratings or in Task 1."

## Unclear

- [x] **6. "Scoring mistakes cannot explain this"** (line 800)
  - Problem: the check covers the recorded file names. It cannot show what appeared on screen.
  - Fix: "We found no scoring mistakes that could explain this."
- [x] **7. "Because they confused the targets with N170 distractors"** (line 800)
  - Problem: this states a cause as a fact. The data show when the errors happened.
  - Fix: "mainly when the wrong map was an N170 map".
- [x] **8. "We added these checks after planning the study"** (lines 732–733)
  - Problem: the reader cannot tell that the check for hard stimuli was added after inspecting the data. Only the end of Section 4.3 says so.
  - Fix: "None of these checks was planned in advance, and we added the check for hard stimuli after inspecting the data."
- [x] **9. Unexplained terms**
  - "position relative to zero": say whether the interval includes zero.
  - "all six intervals": the 95% confidence intervals for the six comparisons with the basic topoplot.
  - "MMN template": the target map for MMN.
  - "logged distractor": the wrong map recorded for that trial.
  - "ERP class": use "ERP pattern", as in the main paper.
- [x] **10. Missing limit of the re-analysis** (Section 4.3, first paragraph)
  - Problem: only the ratings were re-analyzed without the eight flagged participants.
  - Fix: add "We did not repeat the Task 1 and Task 2 analyses without them", or run those analyses.

## Trivial or repeated

- [x] **11. The Task 1 refit result appears three times**: in the opening, Table S7 and Section 4.3. Keep the *p* values in Section 4.3 and shorten the opening.
- [x] **12. "Both images are single-participant maps"** (lines 803–804) explains nothing, because all 30 stimuli are. Keep only the low voltage range and the lateral positivity.
- [x] **13. The list after "We found none"** (lines 794–797) repeats the criterion in Table S7. Shorten one of them.

## Grammar

- [x] **14. "(3 and 5, respectively)"** (line 789) has nothing to refer to. Fix: "one always chose 3, the other always 5".
- [x] **15. "… of trials, against a P3 distractor in 69.6% and 66.1%"** (lines 800–801) is a comma splice. Fix: "… of trials, but in 69.6% and 66.1% against a P3 distractor".
- [x] **16. "Ratings re-analyzed without all 8"** (line 753). Fix: "Ratings re-analyzed without these 8 participants".

## Numbers that match the data

- 3,213 Task 1 trials and 30 stimuli
- MMN_19: 42.2% correct, *n* = 116; MMN_29: 46.2% correct, *n* = 104
- Against N170 maps: 16.7% and 20.0% correct; against P3 maps: 69.6% and 66.1%
- 27–36 trials with these two stimuli per visualization

Taken over all their trials, neither stimulus is significantly below 50% (exact binomial tests: *p* = .11 and *p* = .49). Against N170 maps, both are (*p* < .001).

## Not checked

- Only the Task 1 and Task 2 primary models were run again, with and without the eight flagged participants (`scripts/flagged_participants_sensitivity.R`). The published numbers were reproduced. The rating models and the Task 1 refit without the hard stimuli were not run again.
- The color scales (±1.5 and ±1.7 µV) and the descriptions of the maps were not compared with the stimulus files.
