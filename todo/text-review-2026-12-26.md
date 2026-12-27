# Text review of journal.typ

26 Dec 2026, checked at commit b5e96a3. Nothing in the paper was changed.
Scope: the main paper. The supplement was read only to check claims in the paper.

[ ] open · [x] done. Every item gives the place, the problem and a suggested fix.
Line numbers refer to `journal.typ` today; they will shift after edits, so search for the quote.

**Start with** A1–A5: they concern the main message. A6–A14 are smaller errors. B is about
logic, C about hard passages, D about text to cut, E about grammar.

## A. Incorrect, or stronger than the evidence

- [x] **A1. "No design hindered pattern comparison"** (abstract, [L66](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L66); also [L1118](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1118), [L1277](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1277), heading [L1116](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1116))
  - Problem: a non-significant test does not show that there was no effect. Task 1 was close to
    the threshold (p = .057). Four of six designs scored 3 to 5 points lower, and the interval for
    bivariate range reaches −11.3 points. Without the two hard target images the overall test is
    significant (p = .029, supplement), which the paper never mentions.
  - Fix, abstract: "We found no significant loss in pattern comparison, although small losses for
    some designs cannot be ruled out."
  - Fix, Section 6.1: report the p = .029 refit in one sentence.
  - Related: Table S7 says "no conclusion changes" for this refit, but the overall test does change.
    The wording comes from `supplement.typ` [L73–74](../The%20Art%20of%20Uncertain%20Topoplots/supplement.typ#L73), which looks only at the six intervals.

- [x] **A2. "Evidence in favor of juxtaposed over superimposed"** (abstract, [L71](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L71); conclusion, [L1281](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1281))
  - Problem: the evidence is ratings and comments. Performance did not differ. The paper's own
    review ([L443–445](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L443)) found that of three uncertainty studies with a significant result for combined
    tasks, two favored superimposed maps, and Correll et al. 2018 recommend superposition for such tasks. Section 7.2
    mentions only the ratings that agree with us.
  - Problem: adjacent plots, the recommended default, were among the slowest designs
    (36% longer in Task 1, 39% in Task 2).
  - Fix, abstract: "Participants preferred juxtaposed to superimposed designs." Mention the opposite
    performance results in Section 7.2.

- [x] **A3. The basic topoplot shows no SE, yet it did as well in Task 2** ([L982–986](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L982), [L1120–1128](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1120))
  - Problem: this is the most surprising result, and the paper never discusses it. SNR cannot be read
    from a map without SE. Equal scores suggest that participants clicked by voltage, or that voltage
    alone predicts SNR well in these stimuli.
  - Fix: say it directly in Section 7.1, and report how well a pure "click the voltage peak" strategy
    would score. That number also tests the second reason at [L1124](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1124).

- [x] **A4. Color differences between conditions are not reported as a limitation** ([L454–456](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L454), [L698–710](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L698))
  - Problem 1: the basic topoplot used RdYlBu, all other voltage maps RdBu. The baseline of every
    comparison therefore differs in color as well as in uncertainty.
  - Problem 2: in Figure 3a the Task 1 target has a rainbow color map and shows no uncertainty. The
    text never says so. RdYlBu contains yellow, so the basic topoplot may look more like the target.
  - Problem 3: [L699](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L699) says a diverging map has "a neutral color for zero"; in RdYlBu zero is yellow.
  - Fix: describe the target in Section 5.4.1 and add a "Color maps" limitation.
  - Done 26 Dec: the target is described in Section 5.4.1. No "Color maps" limitation (author's decision).

- [x] **A5. Figure 1 is not what participants saw** (caption, [L114](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L114))
  - Problem: panels (b), (c) and (f) show corrected versions. The reader learns this only at [L606](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L606),
    [L1237](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1237) and [L1268](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1268).
  - Fix, caption: "Panels (b), (c) and (f) show corrected versions of the stimuli (Section 8)."
  - Skipped 26 Dec (author's decision).

- [x] **A6. "The region with the strongest signal"** ([L1120](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1120))
  - Problem: Task 2 asked for the highest SNR. The next sentences explain that participants may have
    confused exactly these two.
  - Fix: "the region with the highest SNR".

- [x] **A7. "10 gave the strongest negative rating"** ([L1099](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1099); also [L1101–1103](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1101))
  - Problem: participants gave no such rating. Language models assigned the intensity to their comments.
  - Fix: "for 10 of the 11 participants who commented on the interpretability of bivariate corners,
    the comments were coded as strongly negative (−2)."

- [x] **A8. "More likely to be used in a publication"** ([L1068](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1068))
  - Problem: this was a stated preference. The survey question also asked about "representing signal
    mean *and standard error*", which the basic topoplot cannot do, so the baseline had a handicap.
  - Fix: "Participants said they would rather use adjacent plots and the CI map …", and add the
    question wording to the Ratings limitation ([L1219](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1219)).

- [x] **A9. "Scoring is unaffected"** ([L1214](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1214))
  - Problem: true for the SE that was shown. But the supplement says that with the correct SE the peak
    would move in 8 of 30 stimuli, and the paper leaves this out.
  - Fix: add "With the correct SE, the peak would have been in another region in 8 of 30 stimuli."

- [x] **A10. Three "likely reasons for our result"** ([L1122–1128](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1122))
  - Problem: edge avoidance occurred with every design. It explains low scores overall; it does not
    directly explain why no design beat the baseline.
  - Problem: "looked for the voltage peak" is a guess. The text shows only that the chosen region
    ranked 10th to 14th, without saying that it was the voltage peak.
  - Fix: separate "why scores were low" from "why designs did not differ", and check whether the four
    regions are the voltage peaks.

- [x] **A11. Definition of ERP** ([L130](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L130))
  - Quote: "ERP or event-related potentials are averaged and time-locked EEG trials."
  - Problem: the order is wrong, and an ERP is the average, not the trials.
  - Fix: "An event-related potential (ERP) is the average of many EEG trials aligned to an event."

- [x] **A12. Values "not measured but estimated" beyond the outer electrodes** ([L1157](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1157))
  - Problem: values between electrodes are estimated too, by interpolation. An EEG reader will object.
  - Fix: "because values beyond the outermost electrodes are extrapolated, which is less reliable than
    interpolating between electrodes."

- [x] **A13. Binning "can improve accuracy for value lookup"** ([L457](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L457))
  - Problem: in Padilla et al. the lookup result was 40 m against 30 m bins. As I read it, only the
    highest-point task showed a benefit over continuous color. Please check the paper (Section 3.3).
  - Fix: keep only "for finding the highest point".
  - No change (26 Dec): checked in the paper, Section 3.3.5. Continuous color was also the least accurate in the
    lookup task, so the sentence is correct.

- [x] **A14. "Written informed consent"** ([L1303](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1303))
  - Problem: [L805](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L805) describes an online confirmation. Check which wording the ethics approval uses.
  - Fix: possibly "Participants gave informed consent online; interviewees consented on the recording."

## B. Logic: the sentence does not follow

- [x] **B1. Allen et al. as proof of the difficulty** ([L151–154](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L151))
  - Problem: the paragraph is about uncertainty making maps harder to read. Allen shows that
    uncertainty is often left out. "Less often" also has only one number (20%).
  - Fix: move Allen to the paragraph at [L140](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L140), which says that topoplots rarely show precision.

- [x] **B2. Perceptual studies and probability judgments** ([L244–246](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L244))
  - Quote: "reading uncertainty is not the same as using it to make a decision."
  - Problem: neither of the two approaches being compared involves a decision.
  - Fix: move the sentence to the start of the next paragraph (decision-making studies).

- [x] **B3. "Uncertainty displays are therefore most useful where uncertainty can change a decision"** ([L1131](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1131))
  - Problem: this does not follow from longer completion times, and we did not test decisions.
  - Fix: "Because they take longer to read, we suggest them mainly where uncertainty can change a decision."

- [x] **B4. Preferences "likely reflect familiarity, reading effort and legend complexity"** ([L1144](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1144))
  - Problem: equal accuracy does not show this. HOP is unfamiliar and was still rated more appealing.
  - Fix: base it on the comments (themes "Legend/color mapping" and "Reading effort"), or write "may reflect".

- [x] **B5. "Ratings differed much more than performance"** ([L1061](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1061), [L1136](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1136); abstract, [L69](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L69))
  - Problem: scale points and percentage points cannot be compared in size.
  - Fix: "Ratings differed clearly between designs, whereas performance did not differ significantly."

- [x] **B6. Link from interviews to tasks** ([L408–414](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L408))
  - Problem: "localize brain activity" and "show robustness" do not lead to "find the highest SNR"
    without a step in between. [L403–406](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L403) also chooses the SE without giving a reason.
  - Fix: add one sentence on why SNR combines both needs, and one on why the SE was chosen.

- [x] **B7. Recommendations without support** (table, [L1181–1187](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1181))
  - Uncertainty markers, "Exploring where effects are reliable": markers had no advantage in Task 2
    and were the least appealing design.
  - Bivariate range, "Only when a single map is required": markers are also a single map, so the reader
    does not know which to choose.
  - Fix: give the reason for each row in the text, or weaken these two.

- [x] **B8. "HOP divided participants, and its value depends on the medium"** ([L1149](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1149))
  - Problem: a new claim in the last sentence, with no explanation or number. HOP's higher appeal
    (+0.54) is also missing from the Discussion and the abstract.
  - Fix: give HOP two or three sentences of its own.

## C. Hard to read or understand

- [x] **C1. Center bias numbers** ([L1041–1048](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1041))
  - Problem: "only 36% of the clicks, about their share of the grid (34%)" sounds like no bias at all.
    "0.23 times as many" is hard to picture.
  - Fix: "The peak lay on the border in 26 of 30 stimuli, so accurate participants would mostly have
    clicked there. Only 36% of clicks did. Compared with interior regions of the same score, border
    regions received about a quarter of the clicks (ratio 0.23, 95% CI 0.19–0.28)."

- [x] **C2. Bivariate corners** ([L486–517](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L486)) — the weakest passage in the paper
  - Problem: a chain of very short sentences without links. The palette is praised for three sentences
    before we learn that the rating holds only on black backgrounds. The codes ER1–ER3 are not needed.
    "Rated" suggests people; Bernard et al. computed quality measures.
  - Fix: "We chose the TeulingFig3 palette, which scored well for our kind of task in a computational
    comparison, although only on black backgrounds; our stimuli were white (Section 8)." Cut the rest
    of the defense, because Section 8 repeats it ([L1224](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1224)).

- [x] **C3. CI map: the reader learns the wrong design first** ([L554–556](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L554), [L576](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L576))
  - Problem: the text explains a 95% interval (1.96 SE). Twenty lines later we learn that ours was ±1 SE.
  - Fix: state ±1 SE (68%) in the first paragraph and drop the 1.96 example.

- [x] **C4. The data source of the stimuli is hidden** ([L682–686](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L682))
  - Problem: "ten pattern variations" is not explained. That they are single-participant ERPs from
    ERP CORE can only be guessed from the citation, the Figure 1 caption and Section 8.
  - Fix: open Section 5.3 with the source and what one variation is.

- [x] **C5. What did Task 1 ask?** ([L716–719](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L716), [L770](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L770))
  - Problem: the text says "matched the target most closely"; participants read "same dominant neural
    generator". Generators are not explained, and the text does not say that both alternatives used the
    same design.
  - Fix: quote the question in the text and describe one trial from start to finish.

- [x] **C6. "Alternated … across the predefined trials"** ([L726](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L726))
  - Problem: this seems to conflict with the randomized trial order in the same paragraph.
  - Fix: "The correct alternative was first in half of the trials", if that is right.

- [x] **C7. Statistical analysis** ([L851–877](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L851))
  - Problem: five short paragraphs of model terms. "About 15 participants saw each image, so their
    answers are not independent" does not give the reason.
  - Fix: "Some images were harder than others, so answers to the same image are correlated." Order the
    section by task, because the specifications are already in the supplement.

- [x] **C8. Robustness sentence** ([L986](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L986))
  - Quote: "A two-part model of exact peaks and misses and the rank of the chosen region led to the same conclusion"
  - Fix: "Two further analyses led to the same conclusion: one modeled hits and misses separately, the
    other used the rank of the chosen region."

- [x] **C9. Contributions** ([L178–185](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L178))
  - Problem: "fourfold", then First, Second, Third, "This is complemented by", Finally. The reader counts five.
  - Fix: a list of four, with ratings and feedback inside the third.

- [x] **C10. PF codes** ([L615–617](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L615), [L1202](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1202))
  - Problem: "(PF-1)", "(PF-20)" mean nothing without the cited paper open.
  - Fix: remove the codes and keep the citation.

- [x] **C11. Literature numbers without a message** ([L227–237](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L227))
  - Problem: 426, 75, 25 and 23, then 31 in Table 1. The paragraph points to three figures and never
    says what they show.
  - Fix: move the counts to the supplement and state the main finding of the review.

- [x] **C12. Section 7.2 is one long paragraph** ([L1136–1149](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1136))
  - Problem: it covers our ratings, layouts, three other studies, familiarity, the value of preferences and HOP.
  - Fix: split into (1) what participants preferred, (2) why preference and performance can differ, (3) HOP.

- [x] **C13. Feedback counts** ([L1086–1094](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1086))
  - Problem: a row of number pairs. Bivariate range (19 positive, 10 negative) and the basic topoplot
    (12 and 5) are missing without a comment. 71 participants commented, but the counts and Figure 8
    rest on 61.
  - Fix: name all seven, or say why two are left out, and add the 61.

- [x] **C14. HOP limitations** ([L1249–1270](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1249))
  - Problem: two dense paragraphs, about a quarter of Section 8. One says the HOP understated
    uncertainty, the other that it exaggerated local differences; the reader needs both in one place.
  - Fix: "Our HOP had two flaws: mixed frames understated the uncertainty (0.87 SE on average), and
    independent electrodes made the maps patchier than real data." Leave the rest to the supplement.

- [x] **C15. One thing, many names** (whole paper)
  - design / visualization / visualization technique / visualization type / plot type / representation / approach
  - edge / border / rim of the head; center bias / edge avoidance
  - design space / design pool
  - Task 3 is called a task, but the caption of Figure 3 speaks of "the two objective tasks", and Task 3 is a questionnaire.
  - Fix: "design" for the six, "border region" for the grid, "edge" for the head, "ratings" for Task 3.

## D. Trivial or repeated: shorten or cut

- [x] **D1. "No established convention"**: [L141](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L141), [L174](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L174), [L290](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L290), [L396](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L396). Keep one in the Introduction and the interview result.
- [x] **D2. "First study"**: [L172](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L172), [L280–282](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L280), [L289](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L289). Keep [L172](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L172) and one sentence in Section 2.4.
- [x] **D3. `diegr`**: described at [L143](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L143), [L276](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L276) and [L570](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L570). Keep [L276](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L276); cut [L143](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L143) and shorten [L570](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L570).
- [x] **D4. Basic topoplot, Section 4.1** ([L463–466](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L463)): says three times that the map shows no uncertainty and
  is the baseline, which [L453](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L453) already said. Cut to one sentence.
- [x] **D5. Why a diverging scale**: [L463](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L463), [L473](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L473) and [L699–702](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L699). Keep the last one.
- [x] **D6. Juxtaposed maps need matching**: [L431](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L431) and [L474–475](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L474). Cut the second.
- [x] **D7. "We included this design to test how an added size channel affects reading …"** ([L546](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L546)): true of every design. Cut.
- [x] **D8. "Table 2 defines the outcome measures."** ([L819](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L819)): a section with one sentence. Move the table reference into Section 5.7.
- [x] **D9. Participants** ([L635–637](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L635)): the first two sentences say the same; "voluntary" returns at [L801](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L801).
- [x] **D10. Country answers** ([L656–658](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L656)): "Prefer not to say" and occupations are details for the caption.
- [x] **D11. Interview guide**: mentioned at [L360](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L360) and again at [L377](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L377); "semi-structured" at [L353](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L353) and [L360](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L360). Merge Sections 3.2 and 3.3.
- [x] **D12. When each rating was asked**: [L793](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L793), [L809](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L809), [L811](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L811) and [L1221](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1221). Keep the Procedure.
- [x] **D13. RQ3** ([L630](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L630)): "How do users subjectively evaluate the different approaches" is empty. Fix: "Which designs
  do users find helpful, appealing and suitable for publication?"
- [x] **D14. Software support** ([L201–222](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L201)): five sources for one point. Two or three are enough.

## E. Grammar and style

- [x] **E1.** [L123](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L123) "is challenging task" → "is a challenging task"
- [x] **E2.** [L125](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L125) "But in spatial visualizations the" → "In spatial visualizations, however, the"
- [x] **E3.** [L131](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L131) "is a figure with ERP over a two-dimensional representation of the head, often interpolated" →
  "shows the voltage at one time point, interpolated between electrodes, on a flat drawing of the head"
- [x] **E4.** [L142](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L142) "Although there are some software solutions …" is not a full sentence. Join it to the one
  before, or cut it (D3).
- [x] **E5.** [L147](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L147) "On the other hand" has no first hand → "However,"
- [x] **E6.** [L185](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L185) "for the usage of" → "for using"
- [x] **E7.** [L345](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L345) "At the beginning we conducted" → "We first conducted"
- [x] **E8.** [L703](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L703) "were ± the larger absolute value of the 1st and 99th percentiles" → "The scale ran from −*m* to +*m*,
  where *m* is the larger absolute value of the 1st and 99th percentiles"
- [x] **E9.** [L813](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L813) "The task was:" → "The question was:"
- [x] **E10.** [L984](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L984) "and no comparison with the basic topoplot was" ends too early → "nor was any comparison with the basic topoplot"
- [x] **E11.** [L1019](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1019) extra space in "Task 2 ."
- [x] **E12.** [L1023](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1023) "Only one comparison depended on the outlier rule" → name it: uncertainty markers in Task 1
- [x] **E13.** [L1119](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L1119) "need not break the map" → "does not have to make the familiar map unreadable" (see A1)
- [x] **E14.** [L612](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L612) the PDF prints a wrong quotation mark in "Lam et al.'s" and in "Correll et al.'s" (Section 4.4)
- [x] **E15.** [L775–779](../The%20Art%20of%20Uncertain%20Topoplots/journal.typ#L775) the quoted survey questions contain grammar errors. If they are word for word, say so in the caption.
