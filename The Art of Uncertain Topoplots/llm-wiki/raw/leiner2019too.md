---
id: "leiner2019too"
title: "Too Fast, Too Straight, Too Weird: Non-Reactive Indicators for Meaningless Data in Internet Surveys"
source_file: "The Art of Uncertain Topoplots/papers/statistics-software/leiner2019too.pdf"
source_sha256: "e536f73e0bf0cf2820a763a46c07ef1f46f6a10589c5680cfc02540839cd4fd0"
extraction_format: 1
---

# Too Fast, Too Straight, Too Weird: Non-Reactive Indicators for Meaningless Data in Internet Surveys — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Survey Research Methods (2019)                                       c European Survey Research Association
Vol. 13, No. 3, pp. 229-248
                                                                                                   ISSN 1864-3361
doi:10.18148/srm/2019.v13i3.7403                                                  http://www.surveymethods.org

<a id="p001-b002"></a>

<!-- p001-b002 -->
Too Fast, too Straight, too Weird: Non-Reactive Indicators for
              Meaningless Data in Internet Surveys

<a id="p001-b003"></a>

<!-- p001-b003 -->
Dominik J. Leiner

<a id="p001-b004"></a>

<!-- p001-b004 -->
Department of Media and Communication
                                                  LMU Munich, Germany

<a id="p001-b005"></a>

<!-- p001-b005 -->
Practitioners use various indicators to screen for meaningless, careless, or fraudulent responses
in Internet surveys. This study employs an experimental-like design to empirically test the abil-
ity of non-reactive indicators to identify records with low data quality. Findings suggest that
careless responses are most reliably identiﬁed by questionnaire completion time, but the tested
indicators do not allow for detecting intended faking. The article introduces various indicators,
their beneﬁts and drawbacks, proposes a completion speed index for common application in
data cleaning, and discusses whether to remove meaningless records at all.

<a id="p001-b006"></a>

<!-- p001-b006 -->
Keywords: data cleaning, careless responding, meaningless data, paradata, web-based
surveys, online surveys.

<a id="p001-b007"></a>

<!-- p001-b007 -->
1 Introduction                                Detection of uncommon patterns, however, can be auto-
                                                                     mated and, besides, metadata or paradata (Kreuter, 2013)
   Academic researchers and practitioners appreciate                 is easily available in web-based surveys. This includes
respondent-administered Internet surveys for providing an            page/survey completion times, a respondent’s IP address, in-
eﬃcient and cost-minimizing method to collect data. The              formation about the browser, device and screen size, as well
survey mode Internet has become increasingly common                  as more detailed paradata that can easily be collected with lit-
in survey research, not least because response behavior              tle eﬀort (Cellagaro, 2013; Diedenhofen & Musch, 2017; Ol-
in web-based surveys was found similar to pen ’n’ paper              son & Parkhurst, 2013). Paradata has proven helpful to iden-
mail surveys (for a summary see Couper & Bosnjak, 2010).             tify multiple submissions by the same respondent (Bowen,
The uses and limitations of web-based surveys are broadly            Daniel, Williams, & Baird, 2008; Johnson, 2005; Konstan,
discussed in survey methodology textbooks (e.g., Bethlehem           Rosser, Ross, Stanton, & Edwards, 2005; Selm & Jankowski,
& Biﬃgnandi, 2012; Callegaro, Lozar Manfreda, & Vehovar,             2006) and to supplement the screening for careless responses
2015; Fowler, 2009; Groves et al., 2011; Marsden & Wright,           (Barge & Gehlbach, 2012; Bauermeister et al., 2012; Meade
2010; Sue & Ritter, 2012).                                           & Craig, 2012).

<a id="p001-b008"></a>

<!-- p001-b008 -->
Invalid responses are considered one drawback of web-                The paper aims to improve understanding about bad or
based surveys. Although they are not speciﬁc to web-based            low-quality survey data (Schendera, 2007, p. 6). It starts with
surveys, they are more likely to occur on the Internet: A            a summary upon meaningless data and discusses promising
web page “may give respondents a sense of reduced account-           indicators of data quality. Subsequently, it presents four stud-
ability” in comparison to a printed questionnaire (Johnson,          ies that evaluate multiple indicators in terms of their abil-
2005, p. 108), and submitting an online questionnaire re-            ity to identify diﬀerent kinds of meaningless records in self-
quires much less eﬀort than submitting a printed question-           administered Internet surveys. Finally, the paper draws prac-
naire as letter. The increase in invalid records is accompa-         tical conclusions on the application of quality indicators in
nied by a decreased chance of incidentally ﬁnding them. Ev-          ﬁeld research.
ery click in the online questionnaire is automatically encoded
and written into the data set. There is no human typing the                                2 Meaningless Data
answers from printed questionnaires and recognizing uncom-
mon response behavior, such as zigzag patterns in matrix-               As validity and invalidity have several facets, diﬀerent
style question batteries.                                            terms have been used to refer to “bad” survey data. The com-
                                                                     mon characteristic of invalid survey responses is that they do
   Contact information: Dominik J. Leiner, LMU Munich, Depart-       not reﬂect the true characteristics of the survey respondent,
ment of Media and Communication, Oettingenstr. 29, 80538 Mu-         but something else instead—some measurement error. The
nich, Germany, email: leiner@ifkw.lmu.de.                            term meaningless responses is more speciﬁc in attributing
                                                                     this error to the respondent, that is, the respondent is not will-

<a id="p001-b009"></a>

<!-- p001-b009 -->
229

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
230  DOMINIK J. LEINER

<a id="p002-b002"></a>

<!-- p002-b002 -->
ing to give a valid response. Meaningless responses shall be     2.2 Detection of Meaningless Records
distinguished from “pseudo-opinions” (Bishop, Oldendick,
Tuchfarber, & Bennett, 1980) and “nonattitudes” (Franzén,           Meade and Craig (2012) distinguish two routes for de-
2011; Schuman & Presser, 1980) that are caused by respon-        tecting meaningless data. If researchers anticipate meaning-
dents who are unable to provide a valid answer, for exam-        less data to be a serious issue a-priori, additional questions
ple, due to insuﬃcient knowledge or understanding. Such re-      may be included in the questionnaire to identify meaningless
sponses are typically not meaningless, but often reﬂect some     data (for an overview see DeSimone, Harms, & DeSimone,
more general attitudes (Payne, 1950).                            2015). This ﬁrst route is comprised of self-reports (direct
                                                                 questions whether to use the answers for analysis, or scales
   Literature describes the phenomenon of meaningless data       for response behavior; also see Aust, Diedenhofen, Ullrich,
with attributions to causes and appearance: “Satisﬁcing”         & Musch, 2012) and covered measures (scales designed to
(Krosnick, 1991, 1999) and “inattentive or careless re-          measure language understanding or consistent responding,
sponse” (Johnson, 2005; Meade & Craig, 2012, p. 438)             bogus items, or instructed response items). With a focus
refer to the respondent’s intention to give a qualiﬁed an-       on faking behavior, Burns and Christiansen (2011) present
swer. “Response sets” (Jandura, Peter, & Küchenhoﬀ, 2012),       a systematic framework and summary of such methods (also
“response styles” (Van Vaerenbergh & Thomas, 2012) and           see Allen, 1966; Azfar & Murrell, 2009; Lim & Butcher,
“content nonresponsivity” (Meade & Craig, 2012, p. 437;          1996; Pine, 1995). Their summary also covers the second
Nichols, Greene, & Schmolck, 1989) refer to the observation      route for detecting meaningless data: post-hoc analysis of
that an answer is more or less independent from what was         the data collected in the survey. While the ﬁrst route is reac-
asked. Sometimes the term “random responding” is used to         tive (Lavrakas, 2008), the second route identiﬁes anomalies
express that answer options are selected arbitrarily, but this   in the responses’ means, variance, and correlation structure.
is somewhat misleading because meaningless answers rather        Paradata collected during the survey allows for a third path
follow eﬀortless patterns (e.g., always selecting the ﬁrst op-   that is often available, even if the researcher did not consider
tion, Meade & Craig, 2012) instead of being statistically ran-   meaningless data a problem a-priori.
dom.
                                                                    The academic community is just beginning to establish
   The respondent, of course, is only one possible source of     standards on how to identify and handle potentially prob-
invalid data. A ﬁt between the research questions and the        lematic records (Osborne, 2013). In spite of the signiﬁ-
employed measures, the wording of questions (Converse &          cant threats that meaningless records pose to scholarly re-
Presser, 2003; Payne, 1980) are necessary prerequisites for      search, their identiﬁcation in web-based surveys has mostly
useful survey data; and depending on the research design,        been subject to practitioners (Bhaskaran & LeClaire, 2010;
sampling, coverage, and non-response (Dillman, 2013) may         Rogers & Richarme, 2009). But when data cleaning is based
threaten data quality more severely than a few meaningless       on untested assumptions, removing data may render new bi-
records (Weisberg, 2009). Yet, given a systematically and        ases (Bauermeister et al., 2012; Harzing, Brown, Köster, &
rigorously designed questionnaire, those few records have        Zhao, 2012). A researcher may even face the accusation of
the potential to cause serious errors, such as faux-signiﬁcant   data manipulation, if data cleaning is not argued on system-
eﬀects in an experiment.                                         atic research and the cleaned data ﬁts the model better than
                                                                 the original data. With a clear focus on the non-reactive in-
2.1 Systematic Result Biases                                     dicators (paradata and post-hoc analyses of data), this paper
                                                                 asks (RQ 1):
   The hazard posed by meaningless data depends on how
the measurement error aﬀects data structures. In the best           Which non-reactive data quality indicators are the most
case only the accuracy (Wang & Strong, 1996) of the data set     eﬃcient ones in identifying records of meaningless data in
is aﬀected, causing type II errors (not rejecting wrong null-    an Internet survey?
hypotheses; for details see Meade & Craig, 2012). Given
that respondents will usually not give statistically random re-     Nichols et al. (1989) suggest to diﬀerentiate between care-
sponses, the best case is unlikely to occur. More often, we      less responding and faking. To give consideration to diﬀer-
have to assume that meaningless data is systematically dif-      ent kinds of meaningless data, a secondary research question
ferent from valid data regarding response distributions. For     (RQ 2) is:
example, when a respondent always selects the ﬁrst response
option in scales with unbalanced items (for a summary on re-        Which are the most eﬃcient quality indicators to identify
sponse styles see Van Vaerenbergh & Thomas, 2012). Using         speciﬁc types of meaningless data?
such data exposes the researcher to the risk of drawing wrong
conclusions (type I errors) and possibly to make detrimental        Literature provides two studies that empirically test non-
recommendations (Bauermeister et al., 2012; Woods, 2006).        reactive indicators to identify careless cases in Internet sur-
                                                                 veys. Both studies’ questionnaires include one or more ex-
                                                                 tensive personality inventories with 300 and 400 items, re-
                                                                 spectively. Johnson (2005) focuses on the distributions of
                                                                 four quality indicators in a large sample (N = 23076). An el-

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  231

<a id="p003-b002"></a>

<!-- p003-b002 -->
bow criterion identiﬁes clear cut-points in the distributions of     The (3) distance from the sample means is a straightfor-
a straightlining index and the number of missing responses.       ward measure to identify respondents giving atypical an-
Two further indices for inter-item correlation do not show        swers. There is a high face validity of removing outliers, if
such clear cut points. Notably, Johnson (2005, p. 119) found      the sample shows a clean normal distribution and single cases
the diﬀerent consistency measures to identify mostly inde-        or small groups cause “peaks” or lie far outside the limits
pendent sets of cases as being meaningless.                       of three or four standard deviations. Respondents who click
                                                                  the ﬁrst option for every item of a scale, for example, can
   Meade and Craig (2012) include bogus items and self-           cause such an outlier group (ﬁgure 2). Outliers may indicate
reports on response quality in the questionnaire. The arti-       meaningless data, but Bhaskaran and LeClaire (2010) argue
cle compares indices from seventeen quality indicators and        that outliers may as well be valid answers from atypical re-
ﬁnds them to correlate only low to moderately (N = 438).          spondents. Removing outliers will directly aﬀect a sample’s
Based on the results from latent cluster analysis, Meade and      variance and means.
Craig (2012) argue that correlation measures that detect in-
consistent answers, bogus items, and a diligence scale are           The (4) correlation structure within the answers (consis-
most eﬃcient in identifying careless respondents.                 tency) is a chimera. On the one hand, answers about the same
                                                                  construct shall be consistent and therefore highly correlated.
   Johnson (2005), Meade and Craig (2012) provide valuable        The same is expected for measures on related or dependent
insights into the distribution of data quality indicators and     constructs. This renders inconsistent answers suspicious of
the relation of diﬀerent indicators. Yet, both studies do not     being invalid answers. On the other hand, diﬀerentiation be-
employ an external criterion for careless responses. The con-     tween similar but non-identical items might rather indicate
clusion that a response is careless is based on data structure    the respondent’s cognitive eﬀort (Krosnick & Alwin, 1988).
and response anomalies – assuming that the indicators actu-       Vice versa, straightlining results in very high consistency
ally predict careless responding. To test this assumption, and    if scales do not contain reversed items. Kurtz and Parrish
therefore, to determine the predictive validity of the indica-    (2001) argue that valid responses also may seem inconsistent
tors, this study employs an experimental-like design: Some        and Sniderman and Bullock (2004) argue that inconsistent
respondents are asked for careless and fraudulent responses,      answers may simply indicate that the respondent is not famil-
and indicators compete to identify their records.                 iar with the issue under research. In such a case, inconsistent
                                                                  response behavior may just indicate loaded question word-
         3 Non-Reactive Data Quality Indicators                   ing and weak attitudes (Klirs & Revelle, 1986), if not even
                                                                  the attitude itself is inconsistent (Ajzen, 1988; Katz, 1968;
   This paper distinguishes ﬁve classes of non-reactive data      Kuhn, 1991). Last but not least, data cleaning based on cor-
quality indicators. (1) The percentage of missing data is         relations may interfere with hypothesis testing. If only those
important for data cleaning in general (Barge & Gehlbach,         respondents are selected for analysis who show a correlation
2012; Börkan, 2010; Kwak & Radler, 2002; Shin, Johnson,           one seeks to test, this is clearly a violation of prudence.
& Rao, 2012). Unanswered questions are a signiﬁcant lim-
itation for nearly any kind of data analysis and can render a        When using computer-assisted survey modes, (5) comple-
record unusable. Internet surveys can automatically probe or      tion time is routinely available, for example, measured per
reject missing answers to ensure complete data sets (Franzén,     question (CATI) or per questionnaire page (web-based sur-
2011; Krosnick & Fabrigar, 2003; K. C. Schneider, 1985;           vey). Survey completion time is predicted by the personality
Schuman & Presser, 1980). Yet, such ﬁltering may obfus-           trait reliability (Furnham, Hyde, & Trickey, 2013) and cor-
cate cases in which a person just leafs through the question-     relates to (less) measurement artifacts (Malhotra, 2008) and
naire. Regarding the quality of answers, missing data may be      increased attention (Revilla & Ochoa, 2014). Completion
of ambivalent informative value. Unmotivated respondents          time is no quality indicator per se: Many reasons can cause a
likely skip questions (Barge & Gehlbach, 2012), but highly        respondent to complete a 15-minute questionnaire in 5 min-
motivated respondents could as well express an “I do not feel     utes. Filter questions may have hidden substantial parts of
qualiﬁed to answer this question” by omitting the answer.         the questionnaire, or the respondent may be an expert who
                                                                  can respond very quickly. If the interview was face-to-face
   In printed questionnaires, (2) patterns in matrix-style        or via telephone, the interviewer will have an idea of the rea-
questions, such as a Likert question battery (“scale”), are the   sons, but the response codes from a self-administered ques-
most obvious indicator for suspicious data. Annoyed respon-       tionnaire provide little clues.
dents typically paint straight vertical lines (the same response
option is chosen for each item of a scale, also known as             If no legitimate explanation can be found for increased
straightlining, (Schonlau & Toepoel, 2015), diagonal lines,       completion speed (rushing), then we must assume that the
and a combination of both (ﬁgure 1). Such patterns do not         respondent did not answer carefully or did even not read
necessarily render the response invalid, but it seems likely      the questions. Notably, research on interviewer-administered
that the respondents had the pattern in mind rather than the      surveys originally focused on response latencies as a mea-
battery items.

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
232  DOMINIK J. LEINER

<a id="p004-b002"></a>

<!-- p004-b002 -->
Figure 1. Response patterns observed in a Likert-like scale on elaboration. Items 2
     and 9 were reversed. Overall scale consistency was α = 0.85, N = 11201.

<a id="p004-b003"></a>

<!-- p004-b003 -->
Figure 2. Anomalies in the distribution of attitudes measured in a bi-polar scale.
     Means from a 7-point scale with 16 items (N = 11032, see studies 1 and 2 for
     sample details). The peaks at the scale’s middle and extremes are likely caused by
     straightliners.

<a id="p004-b004"></a>

<!-- p004-b004 -->
sure for attitude availability, and found that a longer latency  for 23 online services, and a respondent reports to use each
indicates low-quality data (Draisma & Dijkstra, 2004). A         with the highest possible frequency, the record will appear in
general downside of completion times is their large interper-    the outlier analysis and it most likely contains meaningless
sonal variation (Fazio, 1990; Meade & Craig, 2012, p. 447;       data. If the respondent reports an age of 118 years, this is
Yan & Tourangeau, 2008), which may outweigh variation in         probably not correct, but may be a typo. An age of 99 years
the respondents’ eﬀort. Leiner and Doedens (2010), for ex-       may be a statement agains disclosing personal data. Open-
ample, point out that completion time does not predict test-     ended text questions often provide rich information to better
retest reliability, except for extreme cases. The duration be-   understand the respondent, and they may support the deci-
tween starting and ﬁnishing a questionnaire comprises time       sion of whether to remove a record from the data set or not.
to read, think, and respond, but also time for technical pro-    Nonetheless, meaning and plausibility can hardly be gener-
cessing (Internet transmission, server processing, also see      alized and standardized throughout diﬀerent surveys, which
Stieger & Reips, 2010), and break times that are not actively    is the reason for excluding content-speciﬁc indicators from
spent on the questionnaire, but with leaving the room, check-    this paper.
ing e-mails, social media, and so on. Technical delays typi-
cally become negligible when pages ask for more than three                                    4 Method
or four responses, but breaks may introduce substantial arti-
facts.                                                              To test the indicators’ eﬃciency in identifying cases of
                                                                 meaningless data, four studies were conducted. Their de-
   Practical research will often employ a sixth class of indi-   sign follows an experimental logic so far as respondents
cators: meaning and plausibility. If the questionnaire asks      were assigned into (two) groups that received diﬀerent treat-

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  233

<a id="p005-b002"></a>

<!-- p005-b002 -->
ments. Similar to a design employed by Kemper and Menold         4.2 Participants
(2014) to research interview data fabrication, respondents
in the “low-quality” group were explicitly asked to produce         To collect the data in a realistic situation, and to avoid
meaningless data. The success of the studies depends on          wasting the respondents’ valuable eﬀorts, all studies were
whether the participants follow this instruction. If the re-     coordinated with other research projects. While the respon-
spondents self-reported that they had not followed it (manip-    dents in the HQ group actually participated in an academic
ulation check), their records were removed from analyses.        survey, additional participants in the LQ group did the same
The “high-quality” group completed the questionnaire nor-        questionnaire under the “meaningless data” condition.
mally. The experimental outcome variables, technically, are
the data quality indicators as introduced above. But to better      Participants for the studies were randomly drawn from the
ﬁt practical application, the analysis logic is reversed: Anal-  SoSci Panel (for sample sizes see table 1, below), an aca-
yses do not test whether there was an eﬀect of the treatment     demic access panel whose participants receive no compen-
on the indicators, but if those indicators allow the researcher  sation for completing questionnaires (Leiner, 2016a). The
to tell the high- and low-quality groups apart.                  topic of study 4 required to invite only pool respondents who
                                                                 identiﬁed themselves as employees (age median 42 years),
4.1 Treatment                                                    whereas the demographics of the studies 1 to 3 resemble the
                                                                 pool’s demographics (40-50% employees, 35-39% students,
   The aim was to elicit meaningful answers from the high-       80-88% matriculation standard and above, age median 28-
quality group (HQ) and meaningless data from the low-            36 years, 52-62% female). In the pilot studies 1 and 2 there
quality group (LQ). The treatment started with the invitation:   was a time lag between the original survey (HQ group) and a
The HQ group was invited to a survey on “public opinion”         second sample forming the LQ group, which imposes restric-
(studies 1 and 2), “stress” (study 3), or “communication with    tions on group comparability—although these are of minor
managers” (study 4). The LQ group was invited to a study on      relevance, compared to traditional experiments. In studies
“poor survey data” (studies 1 and 2) or an “uncommon study”      3 and 4, all respondents were invited at the same time, and
(studies 3 and 4). The ﬁrst page of the questionnaire then       assigned randomly to the experimental conditions.
gave away more information. The questionnaire instructions
in the HQ group asked the respondents to give their personal     4.3 Questionnaires
opinions but included no appeal to answer the questions par-
ticularly carefully, except for a subsample in study 3.             The questionnaires were designed by the respective re-
                                                                 searchers in distinct research projects (Beckert, Koch, &
   In the LQ group, the instructions explained that unlike in    Jakubowitz, 2018; Leiner, 2016b; E. E. Schneider, Schön-
other surveys, this questionnaire expects them not to give       felder, Wolf, & Wessa, 2017), and amended by few questions
qualiﬁed answers. Then eye-catching red, large friendly let-     to allow for analyses on meaningless data. The question-
ters (studies 1 and 2, with repetition on the next page) or      naires’ contents are very diﬀerent and there is some variation
a yellow box (studies 3 and 4, only once) gave the exact         in question formats (see below), which avoids overestimating
instruction on how to complete the questionnaire. We as-         speciﬁc indicators in the subsequent analyses. Studying the
sume that all respondents had previous experience with not       quality of answers is only possible if the questionnaires meet
being motivated to do something, so the introduction for the     methodological standards. The SoSci Panel’s terms of use
LQ group asked them to put themselves in such a situation.       support this objective as they demand suﬃcient pretesting,
The LQ group’s instructions in studies 3 and 4 said: “Please     and questionnaires undergo a peer review prior to the survey.
imagine, you had no interest in the subsequent questions, but
your only interest is to attend the lottery.” Studies 1 and 2    4.4 Manipulation Check
were more exploratory: One our of three instructions was
chosen randomly to provoke diﬀerent kinds of meaningless            Records were used for analyses regardless of whether
data (rushing, careless responding, intended faking). Studies    optional questions were answered (see table 1 for details
3 and 4 then focused on careless responding.                     about forced-choice/optional questions), but only if the re-
                                                                 spondents clicked through all pages of the respective ques-
   The instructions in studies 3 to 4 also announced a ques-     tionnaire. In the pilot studies 1 and 2 only respondents
tion at the questionnaire’s end—the manipulation check—          in the LQ group were asked to complete a manipulation
that, unlike the other questions, would require an honest and    check, in studies 3 and 4 all respondents were asked for
careful answer. The manipulation check was then preceded         an honest rating of how they completed the questionnaire.
by another eye-catching instruction to answer this question      The manipulation check contained two bipolar items per LQ
honestly and carefully.                                          group sub-condition in studies 1 and 2 (6-point response for-
                                                                 mat), and two items in studies 3 and 4 (“answered superﬁ-
                                                                 cially/thoroughly”, “hardly/completely read the questions”,
                                                                 4-point response format). According to the manipulation

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
234  DOMINIK J. LEINER

<a id="p006-b002"></a>

<!-- p006-b002 -->
check, several respondents in the LQ group were too careful       tion. More diﬀerentiation is provided by the “longest string”
for this kind of a study. In studies 1 and 2 records were re-     (Johnson, 2005, p. 109), which is the length of the longest
moved from the LQ group if respondents reported that they         sequence of the same answer within an item battery. To ac-
had rudely violated the experimental instructions (table 1).      count for other patterns, mathematical functions and algo-
For example, if they had given particularly correct and care-     rithms were employed to compute indices (Baumgartner &
ful answers (average ≥ 5 of 6), while they should have re-        Steenkamp, 2001; Jong, Steenkamp, Fox, & Baumgartner,
sponded carelessly, or they had answered slowly and thought       2008; Van Vaerenbergh & Thomas, 2012). For each indica-
about questions when they should have rushed. In studies          tor, the index was computed for every matrix-style question
3 and 4, records were removed from both, the HQ and LQ            battery separately, and then these partial indices were aver-
groups, if the average rating given in the two self-report items  aged.
was below the scale’s middle or above, respectively.
                                                                     First, the standard deviation (SD) was chosen to indi-
4.5 Measures                                                      cate straightlining with minor deviations (Barge & Gehlbach,
                                                                  2012). If the respondent checks options in a nearly straight
   The goal of this study was to ﬁnd those quality indica-        line, the SD is close to zero, regardless if the response format
tors that could separate “good” from “bad” records. Five          is a 5, 6, or 7-point scale. Second, an algorithm was created,
categories of non-reactive data quality indicators were intro-    giving one point if two subsequent items receive the same
duced above (missing data, response patterns, distance from       answer (detecting straightlining), one point if the change be-
the sample means, correlation structure, completion time),        tween subsequent items is the same like the recent change
and we computed a series of indicators for each category.         (detecting diagonal lines), and half a point if the change is the
                                                                  same as the next-to-recent change (detecting left-right click-
   To quantify the (A) amount of missing data, we must dis-       ing). No more than one point is given per item, and the point
tinguish compulsory from optional questions, and questions        sum is divided by the number of items (k) minus one, result-
oﬀering a “don’t know” (DK) option from those that do not.        ing in a value between 0 and 1. Third, pretests with man-
Open-ended text inputs where a response is not necessarily        ufactured patterns show that the absolute second derivation
expected (e.g., inputs for “other” and collection of arguments    (d) of response values (ri) is sensitive to straight, diagonal,
or word associations) need special attention. One strategy is     and zigzag lines:
to exclude such variables when computing indices for miss-
ing data, another strategy is to weight each “miss” with the                         d = mean(abs(diﬀ(diﬀ(r))))
probability that the variable is answered by the overall sam-
ple (the quotient of cases where the variable was answered                                   i=1 k−2 |ri |
and those where it was not). Both strategies were employed,                             =
whereas any answer—meaningful or not—counted as an an-
swer. Multiple-choice checkbox questions that allow none,                                    k−2
one, or multiple options to be checked, were excluded from                              = i=1 k−2 |ri+2 − 2ri+1 + ri|
the indices: In the same way as forced-choice questions, they
cannot not be answered, unless there is a minimum of op-                                             k−2
tions to check. From a practical point of view, it does not
matter whether such variables are excluded from the index            Two indicators are based upon the (C) distance from
or not, because their inclusion does not add variance to the      the sample means, eﬀectively identifying atypical records
index, only changes the absolute percentages of missing re-       (outliers). One indicator is the absolute z-scored re-
sponses. The percentage of DK responses was then used as          sponse per item, averaged over all scale items. Inter-case
third indicator for data quality, as choosing the DK option       z-standardization levels the items’ diﬀerent standard devi-
could indicate a lack of motivation or understanding (Shoe-       ations and toughens the index against missing responses.
maker, Eichholz, & Skewes, 2002, p. 195).                         The other indicator is the Mahalanobis distance (Johnson,
                                                                  2005; Mahalanobis, 1936), which is a multivariate measure.
   Matrix-style item batteries (scales) are analyzed to ﬁnd       Missing responses pose a signiﬁcant challenge for the Ma-
(B) visual response patterns. Reversed items that had been        halanobis distance, therefore, variables with more than 20%
re-coded during data collection were re-reversed so that the      item non-response are excluded, and the covariance matrix is
response code of every item resembled the column in the ma-       computed pairwise.
trix (1=ﬁrst response option from left, 2=second from left,
etc.). A series of indicators for visual patterns was tried, and     The (D) correlation structure puts the focus on records
an obvious one was skipped: The number of straightlined           that inﬂuence correlations between variables in an atypical
(short-)scales, i.e., scales where each item received the same    way. The even-odd consistency (Johnson, 2005; Meade &
response. This indicator strongly depends on the number of        Craig, 2012), as the ﬁrst indicator, requires the scale batter-
item batteries and their length, and provides little distinc-     ies being half-split into even and odd items. An index value
                                                                  (mean) is computed for each half set of items after recoding
                                                                  reversed items. This procedure results in two series (even
                                                                  and odd) of k index values per respondent, where k is the
                                                                  number of scale questions. The within-subject correlation

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Table 1                                                                                                                                                                  TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS
Description of the studies, sample sizes, and deletion of records after manipulation check

<a id="p007-b002"></a>

<!-- p007-b002 -->
Study 1                         Study 2                               Study 3                        Study 4
                       (Pilot Study)              (Heterogeneous Data)                      (Replication I)                (Replication II)

<a id="p007-b003"></a>

<!-- p007-b003 -->
Questionnaire topic     political opinions and    political opinions and                       stress perception,           interpersonal
                       attitude characteristics   attitude characteristics                  physical condition, and        communication
                       (constant attitude issue)                                            stress-related behaviors       in organizations
                                                    (randomized issue)

<a id="p007-b004"></a>

<!-- p007-b004 -->
Underlying academic                      Leiner (2016b)                                     E. E. Schneider, Schönfelder,  Beckert, Koch, and
study/publication      (studies 1 and 2 are based on the same survey)                          Wolf, and Wessa (2017)      Jakubowitz (2018)

<a id="p007-b005"></a>

<!-- p007-b005 -->
Questionnaire                      10 scales (2–10 items, 65 items)                             5 scales (5–30 items,         12 scales (4–10 items,
characteristicsa          plus 42 closed-ended and 1 open-ended questions,                      85 items) plus 12 closed       85 items) plus 9 closed
                         2 questions asking for arguments (also open-ended),                and 1 open-ended questions,    and 2 open-ended questions,
                       length 18.5 Min., 16 pages (wave 1 questionnaire, only)                   12.5 Min., 17 pages            11.6 Min., 18 pages

<a id="p007-b006"></a>

<!-- p007-b006 -->
Forced-choice items    ﬁrst 21 of 102 closed-ended single-choice items                           all                            none

<a id="p007-b007"></a>

<!-- p007-b007 -->
Sample speciﬁcsb                -                          -                                     -                         limited to employees

<a id="p007-b008"></a>

<!-- p007-b008 -->
Condition              LQ group HQ group LQ group HQ group                                  LQ group HQ group LQ group HQ group

<a id="p007-b009"></a>

<!-- p007-b009 -->
Data collection        06/2013     07/2011–       11/2012     07/2011–                            01–02/2016                       08/2016
(survey adm. period)               10/2012                    10/2012                       (random. assignment)           (random. assignment)

<a id="p007-b010"></a>

<!-- p007-b010 -->
Survey response ratec  26%         25%            27%         25%                           31%       21%                  18%        12%

<a id="p007-b011"></a>

<!-- p007-b011 -->
Complete records       625         621            427         10580                         418       854                  411        727

<a id="p007-b012"></a>

<!-- p007-b012 -->
Records removedd       134            -e 97                            -e 50 6 90 4
                                                      23%
Percentage             22%                                                                  12%       1%                   22%        <1%

<a id="p007-b013"></a>

<!-- p007-b013 -->
Analysis sample        475         621            321         10580                         368       848                  321        723

<a id="p007-b014"></a>

<!-- p007-b014 -->
The high-quality group (HQ) is the original sample of the respective underlying academic study. The low-quality group (LQ) completed the same questionnaire, but

<a id="p007-b015"></a>

<!-- p007-b015 -->
carelessly or giving fake responses.
a The length is the HQ group’s median completion time. b All samples were recruited from the SoSci Panel (Leiner, 2016a) and are very similar in their characteristics,
except for study 4. c Minimum response rate (response rate 1, AAPOR). d Records of respondents were removed when they reported in the manipulation check
that they did not follow the instructions to complete the questionnaire either carefully (HQ) or carelessly (LQ). e There was no manipulation check for the HQ groups

<a id="p007-b016"></a>

<!-- p007-b016 -->
in studies 1 and 2.

<a id="p007-b017"></a>

<!-- p007-b017 -->
235

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
236  DOMINIK J. LEINER

<a id="p008-b002"></a>

<!-- p008-b002 -->
coeﬃcient between these series is a combined measure of          structed response items like “please select «fully disagree» in
consistent responding within the scales and diﬀerentiating       this line” (DeSimone et al., 2015). In the latter both condi-
between the scales. Another measure for intra-scale con-         tions, three such items were placed in diﬀerent scale batter-
sistency is inspired by the idea of using regressions (Burns     ies.
& Christiansen, 2011; Jandura et al., 2012): Within each
scale battery, linear regression models predict every scale         An indicator’s eﬀectiveness is quantiﬁed by its capabil-
item’s response based on the responses received for the other    ity to correctly identify the records from the LQ group (true
scale items. The absolute residuals for each item are aver-      positive). Given the indicator’s distribution for the over-
aged per scale. To create an index of scale inconsistency,       all sample, a threshold/cut-oﬀ value (percentile) is calcu-
the average scale residuals are again averaged. A large index    lated for every indicator that identiﬁes (predicted positive)
of residuals then indicates arbitrary responding. Note, that     as many records as there are records in the LQ group. The
only intra-scale consistency is used as an indicator. Resid-     primary performance criterion then is the percentage of LQ
uals from an all-dataset-model (inter-measure consistency)       records that have been correctly identiﬁed by the chosen cut-
were not tested, as such an indicator is prone to increase type  oﬀ value. This metric is also known as sensitivity, true pos-
I errors in hypotheses testing when used for cleaning data.      itive rate, or hit rate. An ideal indicator has a sensitivity
                                                                 of 100%; it identiﬁes all LQ records and none of the HQ
   The (E) completion time (also known as response time)         records. The distribution of some indicators lacks diﬀer-
was server-side recorded for each page in the questionnaire,     entiation (many records have the same indicator value) and
with the pages usually containing several questions and/or       does therefore not allow for a cut-oﬀ value that identiﬁes
items. In studies 1 and 2 some pages (the instructions and       the exact number of records. In that case, a larger number
the manipulation check) showed diﬀerent contents, depend-        (over-identiﬁcation) of records is identiﬁed as predicted pos-
ing on the experimental condition; these were removed from       itive, and the sensitivity is linearly corrected for that over-
analyses. The same would be necessary if ﬁlter questions         identiﬁcation. While the sensitivity gives an impression for
were to vary the content substantially. The ﬁrst indicator then  practical application, it depends on the relation of the LQ
is the absolute time spent to complete all (relevant) pages.     and HQ group sizes, and is speciﬁc for the chosen cut-oﬀ
The second indicator is the same, but after replacing outlier    value. Therefore, the area under the curve (AUC, Fawcett,
times by the typical completion time for the respective page.    2006; Hanley & McNeil, 1982) is calculated as a secondary
As the distribution of completion times is heavily skewed        criterion, describing the indicators’ accuracy, taking chances
(e.g., skewness = 12, kurtosis = 151 for the overall comple-     and varying cut-oﬀ values into account. The fact that there is
tion time in study 1), the per-page medians serve as typical     no manipulation check for the HQ groups in studies 1 and 2
completion time, and an outlier is deﬁned as taking 3/1.34       causes us to underestimate the sensitivity and AUC but does
times the interquartile range (IQR) longer than the median       not change the indicators’ relative ranking.
completion time (this would be 3 SD, if the distribution was
normally distributed). The third indicator is an index of rel-                            5 Pilot (Study 1)
ative completion speed: For each page, the sample’s median
page completion time is divided by the individual completion        Studies 1 and 2 were conducted with the same question-
time, resulting in a speed factor. A factor of 2 means that the  naire about “public opinion”. This questionnaire starts with
respondent has completed a page twice as fast as the typical     polling opinions on public issues (allowing “don’t know” but
respondent. An average speed factor per respondent is com-       no missing data), and then asks detailed questions on one of
puted after the page factors are clipped to a maximum value      these issues (attitudes, relation to values, ambivalence, elabo-
of 3. This avoids disqualifying respondents who incidentally     ration, uncertainty) mostly by means of ﬁve short multi-item
skip a single page. The limit of 3 is based on trials with the   scales, presented in a matrix layout (see Leiner, 2016b for
data from studies 1 and 2. Therefore this measure’s eﬃciency     the questionnaire). A signiﬁcant amount of formally miss-
is possibly overestimated for those two studies                  ing data was generated by open-ended questions asking for
                                                                 arguments pro and contra the issue (Cappella, Price, & Nir,
   Although this paper is about non-reactive indicators, stud-   2002). In Study 1 the detail questions (the second part of
ies 3 and 4 also include few (F) reactive indicators to put the  the questionnaire) were about the same political issue for all
non-reactive indicators’ performance into perspective. Study     respondents.
3 employs an instructional manipulation check (IMC, Op-
penheimer, Meyvis, & Davidenko, 2009, p. 868) and a vari-           The LQ group was subdivided to cover three possible ori-
ant of the IMC that is passed more easily (ﬁgure 3). Both        gins of meaningless survey data: (1) rushing, only in study 1,
variants aim to indicate whether the instructions have been      (2) careless responding, and (3) intended faking (Nichols et
read and understood. Study 4 includes either the easier IMC      al., 1989), with two possible treatment instructions for each
variant, or bogus items like “I am currently ﬁlling out a ques-  sub-condition (Appendix A.2). These six instructions were
tionnaire” (Hargittai, 2009; Meade & Craig, 2012), or in-        randomly assigned to the respondents.

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  237

<a id="p009-b002"></a>

<!-- p009-b002 -->
Figure 3. Simpliﬁed version of the instructional manipulation check (S-IMC). In-
structions in a survey are often repetitive. Just screening such instructions seems
a suﬃcient strategy, and does not necessarily reduce data quality. The simpliﬁed
IMC therefore gives the instruction away in the ﬁrst line. The questionnaire allows
to uncheck the radio buttons, in case that the instruction is read only after answering
has been started. The ﬁgure is a translation from the German version employed in
the questionnaire.

<a id="p009-b003"></a>

<!-- p009-b003 -->
5.1 Results                                                       sequent studies. In the faking sub-condition, completion time
                                                                  performs much worse than in the other two sub-conditions.
   After removing records from the LQ group that have failed      The weighted non-response is the only indicator to identify
the manipulation check, 475 records with meaningless data         faked records. Yet, its fair performance may be an artifact:
had to be distinguished from 621 mostly meaningful records        The participants in the faking sub-condition were instructed
(table 1). The resulting random chance to correctly identify a    not to disclose any true information about themselves (Ap-
record from the LQ group is 0.43, which is also the baseline      pendix A.2), which might be understood as not answering at
for the indicators’ sensitivity as listed in table 2.             all. Looking at this pragmatically, intended faking is virtually
                                                                  invisible with the indicators applied in study 1.
   In the overall sample, not separated by sub-condition, the
indicators based on completion times are most successful in                     6 Heterogeneous Data (Study 2)
identifying records from the LQ group. These indicators
identify about 66% of the LQ records, which, for compari-            Study 2 used the same questionnaire as study 1, but re-
son, corresponds to Nagelkerke’s pseudo R2 of .26 when un-        spondents were randomly assigned to one of 17 diﬀerent po-
derstood as binomial regression (completion time with out-        litical issues in the second questionnaire part. The samples
liers replaced). The scales’ even-odd consistency and the         in studies 1 and 2 already have substantial variance in age
weighted non-response are considerably less eﬃcient. For          and location, but not in education. The variation triggered in
the latter, indicators based on item non-response, a good part    study 2 increases heterogeneity in response behavior like we
of the drop can be attributed to a lack of diﬀerentiation: Near   would expect, for example, in a representative sample.
the cut-oﬀ value, many records share the same non-response
rate, so far too many records exceed the cut-oﬀ value (over-      6.1 Results
identiﬁcation). The other indicators barely exceed random
chance or indicate the LQ records even worse than chance,            The HQ group in study 2 is much larger (nHQ = 10, 580)
such as the number of DK responses and the simple distance        than in study 1. As there is some probability to have mean-
from the sample mean AUC < 0.5).                                  ingless data in the HQ group as well, we must understand the
                                                                  eﬃciency presented in table 3 as a conservative estimate. Not
   When it comes to diﬀerent kinds of meaningless data (sub-      a single indicator can identify a substantial part of the faked
conditions), the LQ groups are smaller while the HQ group         records in the heterogeneous data from study 2, including the
remains the same. Therefore, random chance decreases. As          non-response rate that had shown a fair performance in study
shown in table 2 (right columns), the careless responding         1. We also ﬁnd diﬀerences regarding careless responding:
sub-condition reﬂects the indicators’ performance observed        While completion time is, again, the most eﬃcient indica-
for the overall sample. In the rushing sub-condition, comple-     tor, (in)consistent responding cannot identify LQ records in
tion time is the only relevant indicator. This suggests that the  study 2. On the other hand, eﬀortless response patterns can
manipulation failed: Doing a questionnaire as fast as possi-      play their strengths in study 2, nearly closing up to the sensi-
ble (as the rushing instruction asked for) does not necessarily   tivity of completion time. The fact that this respectable sen-
provoke meaningless responses. Rushing is more likely one         sitivity is not accompanied by a similarly convincing AUC
possible outcome of careless responding than its cause. Con-
sequently, the rushing sub-condition is not used for the sub-

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Table 2
                   Indicator eﬃciency in Study 1

<a id="p010-b002"></a>

<!-- p010-b002 -->
Overall sample (not separated by sub-condition)  Sensitivity by sub-condition

<a id="p010-b003"></a>

<!-- p010-b003 -->
not  over-                            careless   intended
                                                                                                              rushing   responding
                   Data Quality Indicator                    sensitivity computed identiﬁcation AUC                                 faking

<a id="p010-b004"></a>

<!-- p010-b004 -->
Item non-response (irrel. variables excluded) 0.489  0    +59.2  0.611                     0.310     0.321       0.246
                                                                             +51.4  0.729                     0.308     0.500+      0.503+
                   Item non-response (weighted)              0.529+     0    −44.2  0.451                     0.183-    0.218       0.125-
                                                                                    0.540                     0.260     0.331       0.270
                   DK responses                              0.392-     0     +4.6  0.586                     0.277     0.458       0.353
                                                                                 -  0.566                     0.287     0.340       0.287
                   Straightlining (longest string)           0.477      0           0.575                     0.287     0.389       0.331
                                                                              +1.1  0.355                     0.205-    0.063-      0.074-
DOMINIK J. LEINER  Straightlining (avg. within scale SD)     0.501      8        -  0.557                     0.313     0.417       0.279
                                                                                 -  0.640                     0.282     0.403+      0.294
                   Patterns (algorithmic)                    0.494      0        -  0.537                     0.287     0.375       0.243
                                                                                 -  0.766                     0.518+    0.604++     0.353
                   Patterns (second derivation)              0.480      22       -  0.760                     0.487+    0.597++     0.360
                                                                                 -  0.740                     0.451+    0.625++     0.324
                   Average Item Distance from Sample Mean    0.326-     8           0.500                     0.239     0.188       0.180
                                                                              +0.6
                   Mahalanobis Distance from Sample Mean     0.491      0        -
                                                                                 -
                   Even-odd consistency (split-half scales)  0.556      29

<a id="p010-b005"></a>

<!-- p010-b005 -->
Intra-scale residuals (inconsistency)     0.463      22

<a id="p010-b006"></a>

<!-- p010-b006 -->
Absolute completion time                  0.665+     0

<a id="p010-b007"></a>

<!-- p010-b007 -->
Absolute completion time (outliers replaced) 0.659+  0

<a id="p010-b008"></a>

<!-- p010-b008 -->
Relative completion speed (speed index)   0.636+     0

<a id="p010-b009"></a>

<!-- p010-b009 -->
Random chance to identify a LQ record     0.433      -

<a id="p010-b010"></a>

<!-- p010-b010 -->
(LQ group nLQ : HQ group nHQ)             (475:621)                                        (195:621) (144:621) (136:621)

<a id="p010-b011"></a>

<!-- p010-b011 -->
The sensitivity indicates the indicator’s eﬃciency to identify meaningless data (see chapter 4 for details on sensitivity, over-identiﬁcation and AUC). The
                   column Not computed indicates the number of records for which the indicator could not be computed, such records were treated as “not identiﬁed as
                   meaningless.”
                   - Below random chance + AUC ≥ 0.7 ++ AUC ≥ 0.8 +++ AUC ≥ 0.9

<a id="p010-b012"></a>

<!-- p010-b012 -->
238

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  239

<a id="p011-b002"></a>

<!-- p011-b002 -->
Table 3
Indicator sensitivity in Study 2 per sub-condition

<a id="p011-b003"></a>

<!-- p011-b003 -->
Data Quality Indicator                                             Careless    Intended
                                                                  responding    faking

<a id="p011-b004"></a>

<!-- p011-b004 -->
Item non-response (irrelev. variables excluded)                       0.033        0.008-
Item non-response (weighted)                                          0.031        0.008-
DK responsesa                                                         0.101        0.069
Straightlining (longest string)                                       0.050        0.040
Straightlining (avg. within scale SD)                                 0.262+       0.073
Patterns (algorithmic)                                                0.252        0.106
Patterns (second derivation)                                          0.246        0.073
Average Item Distance from Sample Mean                                0.041        0.024
Mahalanobis Distance from Sample Mean                                 0.139        0.114
Even-odd consistency (split-half scales)                              0.000-       0.016
Intra-scale residuals (inconsistency)                                 0.082        0.114
Absolute completion time                                              0.266++      0.033
Absolute completion time (outliers replaced)                          0.254++      0.024
Relative completion speed (speed index)                               0.246++      0.041
Random chance                                                         0.011        0.011
(nLQ : nHQ)
                                                                  (122:10580)  (123:10580)

<a id="p011-b005"></a>

<!-- p011-b005 -->
For intended faking (right column), the AUC does not exceed 0.624. Due to the large sam-

<a id="p011-b006"></a>

<!-- p011-b006 -->
ple, over-identiﬁcation was not an issue
a Except for DK responses (22% / 16%).
- Below random chance, + AUC ≥ 0.7, ++ AUC ≥ 0.8, +++ AUC ≥ 0.9.

<a id="p011-b007"></a>

<!-- p011-b007 -->
suggests that the strength of eﬀortless patterns lies in identi-  questionnaire very carefully (nH1 = 413) or were not given
fying a rather speciﬁc part of careless responding.               such an instruction (nH2 = 438). The instructions in the LQ
                                                                  and HQ groups, if given, were labeled “important advice”
                   7 Replication I (Study 3)                      and highlighted visually.

<a id="p011-b008"></a>

<!-- p011-b008 -->
Study 3 employed a questionnaire on stress percep-             7.1 Results
tion, physical condition, and stress-related behaviors (E. E.
Schneider et al., 2017). The questionnaire includes scales           The instructional manipulation check (IMC) can correctly
with considerably more items than studies 1 and 2. The            identify 365 out of 368 LQ records (99%). This seems a
longest scale consisted of 30 items that were presented on        compelling rate, but the IMC also identiﬁes 347 of 852 HQ
two pages but analyzed as one scale to obtain the pattern and     records (41%) as meaningless data. According to other stud-
consistency indicators (when treated as two scales, the in-       ies with respondents from the same access panel, it is very
dicators’ performance would improve slightly). DK options         unlikely that more than 5% of the HQ records actually con-
are not oﬀered by this questionnaire. To allow for compari-       tain meaningless data. Such an over-sensitive indication is
son of non-reactive and reactive indicators, two instructional    not untypical for the IMC (Revilla & Ochoa, 2014). Table
manipulation checks (the original IMC, and a simpliﬁed ver-       4 accounts for the over-identiﬁcation and therefore reports a
sion) were included in the questionnaire.                         sensitivity of about 0.6 for the IMC, instead of 0.99. This is,
                                                                  of course, only a theoretical value, since the IMC does not
   The LQ group (nLQ = 368) was asked to imagine that             provide any diﬀerentiation that would allow for not losing
they had no interest in the questionnaire and only to ﬁll it      substantial parts of the meaningful records.
out to enter a lottery for a 25 e voucher. In response to
concerns that respondents may answer “too careful” in the            Over-identiﬁcation was better for the simpliﬁed IMC, but
LQ group, an announcement was included that one would             even this version misidentiﬁed 30% HQ records, while 87%
afterward have the option to complete the questionnaire care-     of LQ records were identiﬁed correctly. The completion time
fully. These records did not become part of the HQ group.         that showed above-average performance in studies 1 and 2,
Respondents in the HQ group could also enter a lottery. In        and also performs best in study 3, achieves an identiﬁca-
study 3, the respondents from the HQ group (nHQ = 851)            tion rate similar to the IMC (87% for the relative completion
were assigned to two diﬀerent conditions: They were either        speed) while losing much fewer records from the LQ group
instructed to attentively read the questions and complete the     (6%). This suggest following Aust et al. (2012, no. pg) who

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
240                                    DOMINIK J. LEINER

<a id="p012-b002"></a>

<!-- p012-b002 -->
Table 4
     Indicator eﬃciency in Study 3

<a id="p012-b003"></a>

<!-- p012-b003 -->
LQ v. HQ no instruction LQ v. attentive instruction

<a id="p012-b004"></a>

<!-- p012-b004 -->
Data Quality Indicator            Sensitivity AUC Sensitivity                 AUC

<a id="p012-b005"></a>

<!-- p012-b005 -->
Item non-response (exclusion)       0.375-                 0.231    0.385-    0.205
     Item non-response (weighted)        0.163-                 0.239    0.160-    0.209
     Straightlining (longest string)     0.484                  0.614    0.522     0.640
     Straightlining (within-scale SD)    0.625+                 0.712    0.630     0.691
     Patterns (algorithmic)              0.633                  0.695    0.639+    0.711
     Patterns (second derivation)        0.641+                 0.712    0.663+    0.715
     Avg. Item Distance                  0.318-                 0.306    0.361-    0.339
     Mahalanobis Distance                0.622                  0.664    0.628     0.669
     Even-odd consistency                0.394-                 0.410    0.399     0.390
     Intra-scale residuals               0.571                  0.611    0.579     0.615
     Absolute completion time            0.883+++               0.944    0.883+++  0.951
     Abs. completion time (outliers)     0.894+++               0.959    0.897+++  0.964
     Relative completion speed           0.897+++               0.961    0.905+++  0.966
     IMC (solved perfectly)              0.574                  0.689    0.609+    0.715
     IMC (clicked title)                 0.578                  0.697    0.612+    0.725
     Simpliﬁed IMC                       0.690+                 0.772    0.743++   0.802
     Random chance                       0.457                  0.500    0.471     0.500
     (nLQ : nHQ)
                                       (368:438)                       (368:413)

<a id="p012-b006"></a>

<!-- p012-b006 -->
The LQ group (nLQ = 368) was compared either to an HQ group that received no instruction how to
     complete the questionnaire or to an HQ group that received an attentive instruction.
     - Sensitivity below random chance, + AUC ≥ 0.7, ++ AUC ≥ 0.8, +++ AUC ≥ 0.9.

<a id="p012-b007"></a>

<!-- p012-b007 -->
state that the applicability of the IMC is “limited to studies  three instructed response items (items saying which response
in which data quality is dependent on the careful reading of    option to check) spread throughout three of six scales (5 to
instructions.”                                                  24 items). A fourth sub-condition without any reactive qual-
                                                                ity indicators was excluded from the analyses for its diﬀerent
   Results, when controlled for random chance, do not           overall number of items.
show systematic diﬀerences between the HQ group’s sub-
conditions employed in study 3. Records from the LQ group       8.1 Results
are no easier to identify if the HQ group was instructed to
complete the questionnaire carefully, than if they were not.       Although a diﬀerent issue was presented to a diﬀerent
                                                                sample in study 4, the overall indicator performance is simi-
                   8 Replication II (Study 4)                   lar to the previous studies (table 5). Again, completion time
                                                                is the most eﬀective non-reactive indicator. The IMC, a re-
   Study 4 employed yet another questionnaire, researching      active indicator, again is disproportionately strict—but not
interpersonal communication in organizations (Beckert et al.,   the newly included reactive indicators: Instructed response
2018; Breitsohl & Steidelmüller, 2018). Only employees          items perform similarly good as completion time, and the
having a supervisor were allowed for this study. The instruc-   bogus items can outperform any other indicator. Only three
tion for LQ group respondents was to imagine that they had      bogus items are suﬃcient to correctly identify 92% of the
no interest in the questionnaire, but only wanted to attend     meaningless records.
the lottery. They were explicitly asked not to complete the
questionnaire carefully. Like in study 3 an option was an-                                 9 Discussion
nounced to complete the questionnaire carefully, afterwards,
and again, these respondents did not become part of the HQ         If participants take the time to plausibly falsify a question-
group.                                                          naire (faking), we are virtually unable to recognize this from
                                                                the non-reactive indicators applied in studies 1 and 2. This
   Both, the HQ and LQ groups were split into three condi-      ﬁnding was replicated with data from another online survey
tions that employed diﬀerent reactive quality indicators. The   (Bergwinkl et al., 2018) that is not presented in this paper,
questionnaire either contained a simpliﬁed IMC, or three bo-
gus items (items with only one possible response option), or

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  241

<a id="p013-b002"></a>

<!-- p013-b002 -->
Table 5
Indicator eﬃciency in Study 4

<a id="p013-b003"></a>

<!-- p013-b003 -->
Data Quality Indicator                                                                Over-
                                                                 Sensitivity identiﬁcation AUC

<a id="p013-b004"></a>

<!-- p013-b004 -->
Item non-response (weighted)a                                      0.431        +24.9%   0.628
Straightlining (longest string)                                    0.399        +24.0%   0.571
Straightlining (within-scale SD)                                   0.567+                0.711
Patterns (algorithmic)                                             0.486            -    0.633
Patterns (second derivation)                                       0.559+           -    0.759
Avg. Item Distance                                                 0.134-         +0.3%  0.227
Mahalanobis Distance                                               0.321            -    0.437
Even-odd consistency                                               0.271-           -    0.542
Intra-scale residuals                                              0.349            -    0.475
Absolute completion time                                           0.850+++         -    0.947
Abs. completion time (outliers replaced)                           0.857+++         -    0.950
Relative completion speed                                          0.857+++         -    0.950
Simple Instructional Manipulation Checkb                           0.384            -    0.631
Instructed Responsec                                               0.851+++    +111.8%   0.919
Bogus Itemsd                                                       0.923+++       +3.1%  0.951
Random chance                                                      0.307b,c,d     −1.1%  0.500
(nLQ : nHQ)
                                                                 (321:723)

<a id="p013-b005"></a>

<!-- p013-b005 -->
a The performance of weighted and non-weighted item non-response was nearly identical.
Statistics on reactive indicators (end of the table) are based on subsets with N = b343, c330,
d323 (random chance b 0.297, c 0.335, d 0.297).

<a id="p013-b006"></a>

<!-- p013-b006 -->
- Sensitivity below random chance, + AUC ≥ 0.7, ++ AUC ≥ 0.8, +++ AUC ≥ 0.9.

<a id="p013-b007"></a>

<!-- p013-b007 -->
researching the perception of transgender persons. The ques-     studies 1 and 2. Yet, the replication of this good result fails
tionnaire had been answered by a substantial number of re-       in studies 3 and 4 where diﬀerent questionnaires are em-
spondents who had publicly stated that they would try and        ployed. The other classes of non-reactive indicators (item
disturb the survey (survey trolls). As the malicious respon-     non-response, untypical responses, and inconsistent answer-
dents could reliably be identiﬁed by other means (timestamps     ing within scales) are of little help in identifying meaningless
and the HTTP referer), the non-reactive indicators could be      data.
tested. The distances from the sample means achieved the
best AUC with 0.73, which conﬁrmed that the survey trolls           Studies 3 and 4 also employ reactive indicators to allow
would have been successful in biasing the means, but also        direct comparison to the non-reactive indicators. Instructed
that intended faking is barely identiﬁable by non-reactive in-   response items identify careless records similarly good as
dicators. In this respect, interviews sophistically falsiﬁed by  completion time. Bogus items outperform completion time,
respondents substantially diﬀer from interviews falsiﬁed by      although this paper cannot address the question, whether this
lazy interviewers (Menold & Kemper, 2014). The present           outstanding performance can be generalized: Bogus items
studies cannot tell if reactive indicators had performed bet-    were employed only in a sub-sample of only one study.
ter, but there are reasonable doubts: Consciously intended,
motivated faking seems to involve a certain amount of atten-               10 Implications and Recommendations
tion to the questionnaire. A respondent making up coherent
responses will likely pass attention checks.                        Two recommendations can be derived from these results.
                                                                 The ﬁrst is, to make use of completion times to identify
   Much more promising are the results on careless respond-      meaningless data in web-based surveys. At least when the
ing: The response to the ﬁrst research question (RQ1) is that    questionnaire does not require respondents to look up in-
a substantial share of meaningless records can be identiﬁed      formation or is otherwise more quickly to complete for ex-
by completion time. This indicator class consistently shows      perts. The integration of multiple indicators is beyond the
the best performance among the non-reactive indicators. A        scope of this paper but could improve the identiﬁcation of
lack of response variation (near-straightlining) also achieves   meaningless data. The second recommendation is to reduce
a respectable identiﬁcation rate for careless responses in       reliance on post-hoc analyses by, for example, sprinkling a
                                                                 few bogus items throughout diﬀerent scale batteries of the

<a id="page-014"></a>

## PDF page 14

<a id="p014-b001"></a>

<!-- p014-b001 -->
242  DOMINIK J. LEINER

<a id="p014-b002"></a>

<!-- p014-b002 -->
questionnaire. As an orientation: Study 4 used three items       to screen for meaningless data, as it allows comparison be-
“I’m currently ﬁlling out a questionnaire”, “I have never        tween diﬀerent questionnaires. Its cut-oﬀ to distinguish the
ever used a computer”, and “My supervisor was born on            LQ from the HQ group in studies 1, 3, and 4 is about 1.3
February 30th.” (note, that the questionnaire in study 4 was     (study 2 is excluded here, because even a small percentage
about the respondent’s supervisor). Negative eﬀects of such      of careless records in the exceedingly large HQ group biases
items have been discussed (Curran, 2016; Goldsmith, 1989),       the cut-oﬀ value). This cut-oﬀ was calculated to estimate the
yet Breitsohl and Steidelmüller (2018) present empirical ev-     potential of the indicator. A pragmatic recommendation is to
idence that these bogus items have little eﬀect on response      use a much more lenient cut-oﬀ of 2.0 to identify particu-
behavior.                                                        larly suspicious records. For those, we must assume that the
                                                                 respondents have not read the questions at all. Depending on
   The identiﬁcation of meaningless data is part of a larger     the questionnaire and sample, one may assess additional in-
data cleaning process (Appendix B), and an important deci-       dicators beyond the scope of this paper, such as the presence
sion is what to do with records that have been identiﬁed as      of meaningful open-ended responses.
meaningless? The answer depends on the survey. Losing
records to deletion has much worse implications in a rep-           One restriction, of course, is crucial before removing
resentative sample than in a convenience sample, and yet it      records with a relative speed index above 2.0: If the ques-
could be the preferable choice. And even when the data is        tionnaire asks for facts or knowledge instead of opinions,
from a convenience sample, there is no data cleaning with-       then completion time is not a valid indicator for meaningless
out side eﬀects: Completion times are independent of most        data. Experts are obviously faster in giving facts than non-
constructs measured in the questionnaires, but still correlate   experts who must select the information from the ﬁling cab-
to some of them. Data not presented here shows a moderate        inet. This does not mean that the experts’ information would
correlation between completion time and political interest in    be meaningless. The same applies to Internet newcomers and
studies 1 and 2, for example. On the contrary, what do we        frequent users: the latter will do a web-based questionnaire
gain by removing meaningless records? This paper did not         faster, but do not necessarily answer less carefully.
discuss to what degree meaningless data distorts the results.
Greszki, Meyer, and Schoen (2015) as well as Moran and                                     11 Limitations
Cutler (1997) argue that those responses may not aﬀect the
results at all. Preliminary results for the above studies sug-      The manipulation employed in studies 1 to 4 can provoke
gest that it largely depends on the research question and ques-  meaningless data only to a limited degree: Respondents from
tionnaire design. Meaningless responses may only increase        the LQ groups often “failed” to respond carelessly. At the
statistical noise or may cause substantial biases and type I     same time, there may be some careless responding in the
errors.                                                          HQ groups as well. This causes predominantly conserva-
                                                                 tive estimates of indicator eﬃciency. Also, some liberties
   Even the best available non-reactive indicators identify      were taken regarding group assignment in studies 1 and 2:
only a fraction of the problematic records, and the present      The HQ group (the reference group in both studies) and the
ﬁndings on bogus items need replication. Therefore, it is still  LQ groups were invited separately at diﬀerent points of time.
an uncertain diagnosis, whether a questionnaire was com-         This limitation has been addressed in studies 3 and 4. Finally,
pleted carefully or not. If there are arguments to remove        this study includes neither self-reports nor scales designed to
probably meaningless records, this means to also remove          measure inconsistent or faked responding. Studies 3 and 4
some valid questionnaires. The amount of valid data that is      give some impression on how eﬀective reactive measures for
lost depends on the percentage of problematic records in the     data quality could be, but do not cover the full range of such
data set.                                                        measures.

<a id="p014-b003"></a>

<!-- p014-b003 -->
Regarding the question for a deﬁnite cut-oﬀ value (DeSi-                                12 Conclusion
mone et al., 2015, p. 179), this paper can only give a rough
direction. In the above studies, records were designed to           Meaningless data is a complex issue. Diﬀerent motiva-
be either meaningful or meaningless. In general, we face a       tions and behaviors of the respondents cause disperse out-
broad continuum between completely meaningless answers           comes: Some respondents give inconsistent answers, others
and painstaking accuracy. The results for the IMC (studies 3     skip items, reduce diﬀerentiation or follow further response
and 4) and the lack of fully inconsistent (“random”) response    styles (Van Vaerenbergh & Thomas, 2012). Yet, none of
behavior suggest that some average attention is much more        these patterns is characteristic of the majority. The closest
typical for online survey respondents than utmost diligence      thing to a common characteristic of careless responding is the
or completely meaningless responding. Facing this contin-        motivation to save time: Completion times were found to be
uum, it might be a good strategy to focus on the most careless   a useful indicator of meaningless data throughout four stud-
records, assuming that these threaten data quality the worst.    ies. But in summary, the accuracy of isolated non-reactive
                                                                 indicators is limited. A direction might be to address the
   The average relative completion speed is a good candidate

<a id="page-015"></a>

## PDF page 15

<a id="p015-b001"></a>

<!-- p015-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  243

<a id="p015-b002"></a>

<!-- p015-b002 -->
complexity of diﬀerent response behaviors by using multi-          Bergwinkl, S., Hille, L., Marinova, K., Nothvogel, R.,
ple non-reactive indicators at the same time. First attempts              Schwarzer, F., & Xu, A. (2018). Weniger Vorurteile
suggest a non-linear combination so that each indicator only              gegenüber Transgendern durch Kontakt über Youtube-
identiﬁes particularly abnormal cases in its own respect.                 Videos? Unpublished manuscript.

<a id="p015-b003"></a>

<!-- p015-b003 -->
This paper leaves several questions unanswered: In which        Bethlehem, J. & Biﬃgnandi, S. (2012). Handbook of web
settings are reactive indicators, such as bogus items, a bet-             surveys. Hoboken, NJ: Wiley.
ter replacement for non-reactive indicators? To what degree
does the removal of meaningless records aﬀect the results’         Bhaskaran, V. & LeClaire, J. (2010). Online surveys for dum-
quality? Shall we accept the possible removal of carefully                mies. Hoboken, N.J: Wiley.
completed records? And what are the ethical implications of
evaluating metadata that respondents don’t know about?             Birnbaum, M. H. (2003). Methodological and ethical issues
                                                                          in conducting social psychology research via the inter-
   Collecting survey data through the Internet is more im-                net. In C. Sansone, C. C. Morf, & A. T. Panter (Eds.),
portant for the social sciences than ever before, but this inter-         The Sage handbook of methods in social psychology
view mode is still facing substantial challenges. Not only in             (pp. 359–382). Thousand Oaks, CA: Sage.
view of what became known as the replication crisis in the
social sciences, it is probably good advice to seek a better       Bishop, G. F., Oldendick, R. W., Tuchfarber, A. J., & Ben-
understanding of problematic data and its impact on research              nett, S. E. (1980). Pseudo-opinions on public aﬀairs.
results.                                                                  Public Opinion Quarterly, 44(2), 198–209.

<a id="p015-b004"></a>

<!-- p015-b004 -->
References                            Börkan, B. (2010). The mode eﬀect in mixed-mode sur-
                                                                          veys: Mail and web surveys. Social Science Com-
Ajzen, I. (1988). Attitudes, personality and behavior. Map-               puter Review, 28(3), 371–380. doi:10 . 1177 /
       ping social psychology series. Chicago: Dorsey.                    0894439309350698

<a id="p015-b005"></a>

<!-- p015-b005 -->
Allen, I. L. (1966). Detecting respondents who fake and            Bowen, A. M., Daniel, C. M., Williams, M. L., & Baird, G. L.
       confuse information about question areas on surveys.               (2008). Identifying multiple submissions in internet re-
       Journal of Applied Psychology, 50(6), 523–528.                     search: Preserving data integrity. AIDS and Behavior,
                                                                          12(6), 964–973. doi:10.1007/s10461-007-9352-2
Aust, F., Diedenhofen, B., Ullrich, S., & Musch, J. (2012).
       Seriousness checks are useful to improve data validity      Breitsohl, H. & Steidelmüller, C. (2018). The impact of in-
       in online research. Behavior Research Methods. Ad-                 suﬃcient eﬀort responding detection methods on sub-
       vance online publication. doi:10 . 3758 / s13428 - 012 -           stantive responses: Results from an experiment test-
       0265-2                                                             ing parameter invariance. Applied Psychology, 67(2),
                                                                          284–308. doi:10.1111/apps.12121
Azfar, O. & Murrell, P. (2009). Identifying reticent respon-
       dents: Assessing the quality of survey data on corrup-      Burns, G. N. & Christiansen, N. D. (2011). Methods of mea-
       tion and values. Economic Development and Cultural                 suring faking behavior. Human Performance, 24(4),
       Change, 57(2), 387–411. doi:10.1086/592840                         358–372. doi:10.1080/08959285.2011.597473

<a id="p015-b006"></a>

<!-- p015-b006 -->
Barge, S. & Gehlbach, H. (2012). Using the theory of satis-        Callegaro, M., Lozar Manfreda, K. L., & Vehovar, V. (2015).
       ﬁcing to evaluate the quality of survey data. Research             Web survey methodology. Los Angeles, CA: Sage.
       in Higher Education, 53(2), 182–200. doi:10 . 1007 /
       s11162-011-9251-2                                           Cappella, J. N., Price, V., & Nir, L. (2002). Argument reper-
                                                                          toire as a reliable and valid measure of opinion quality:
Bauermeister, J. A., Pingel, E., Zimmerman, M., Couper, M.,               Electronic dialogue during campaign 2000. Political
       Carballo-Dieguez, A., & Strecher, V. J. (2012). Data               Communication, 19(1), 73–93.
       quality in HIV/AIDS web-based surveys: Handling in-
       valid and suspicious data. Field Methods, 24(3), 272–       Cellagaro, M. (2013). Paradata in web surveys. In F. Kreuter
       291. doi:10.1177/1525822X12443097                                  (Ed.), Improving surveys with paradata: Analytic uses
                                                                          of process information (pp. 261–279). Hoboken, NJ:
Baumgartner, H. & Steenkamp, J.-B. E. M. (2001). Response                 John Wiley & Sons.
       styles in marketing research: A cross-national inves-
       tigation. Journal of Marketing Research, 38(2), 143–        Converse, J. M. & Presser, S. (2003). Survey questions:
       156. doi:10.1509/jmkr.38.2.143.18840                               Handcrafting the standardized questionnaire (20th ed.)
                                                                          In Sage University Papers, Quantitative Applications
Beckert, J., Koch, T., & Jakubowitz, M. (2018). Not what you              in the Social Sciences (Vol. 63). Newbury Park, CA:
       say, but how you say it. Eﬀects of managerial com-                 Sage.
       munication on employee-organization relationships.
       Poster presented at the 7th European Communication          Couper, M. P. & Bosnjak, M. (2010). Internet Surveys. In
       Conference (ECC/ECREA).                                            P. V. Marsden & J. D. Wright (Eds.), Handbook of sur-
                                                                          vey research (2nd ed., pp. 527–550). Bingley: Emer-
                                                                          ald.

<a id="page-016"></a>

## PDF page 16

<a id="p016-b001"></a>

<!-- p016-b001 -->
244  DOMINIK J. LEINER

<a id="p016-b002"></a>

<!-- p016-b002 -->
Curran, P. G. (2016). Methods for the detection of carelessly      Groves, R. M., Fowler, F. J., Couper, M. P., Lepkowski, J. M.,
       invalid responses in survey data. Journal of Experi-               Singer, E., & Tourangeau, R. (2011). Survey Method-
       mental Social Psychology, 66, 4–19.                                ology (2nd ed.). Hoboken, NJ: John Wiley & Sons.

<a id="p016-b003"></a>

<!-- p016-b003 -->
DeSimone, J. A., Harms, P. D., & DeSimone, A. J. (2015).           Hanley, J. A. & McNeil, B. (1982). The meaning and use
       Best practice recommendations for data screening.                  of the area under a receiver operating characteristic
       Journal of Organizational Behavior, 36(2), 171–181.                (ROC) curve. Radiology, 143(1), 29–36.
       doi:10.1002/job.1962
                                                                   Hardeman, S. (2013). Organization level research in sci-
Diedenhofen, B. & Musch, J. (2017). PageFocus: Using                      entometrics: A plea for an explicit pragmatic ap-
       paradata to detect and prevent cheating on online                  proach. Scientometrics, 94(3), 1175–1194. doi:10 .
       achievement tests. Behavior Research Methods, 49(4),               1007/s11192-012-0806-6
       1444–1459. doi:10.3758/s13428-016-0800-7
                                                                   Hargittai, E. (2009). An update on survey measures of
Dillman, D. A. (2013). Mail and internet surveys. Hoboken,                web-oriented digital literacy. Social Science Com-
       N.J.: Hoboken, N.J.                                                puter Review, 27(1), 130–137. doi:10 . 1177 /
                                                                          0894439308318213
Draisma, S. & Dijkstra, W. (2004). Response latency and
       (para)linguistic expressions as indicators of response      Harzing, A.-W., Brown, M., Köster, K., & Zhao, S. (2012).
       error. In S. Presser, M. P. Couper, J. T. Lessler, E. Mar-         Response style diﬀerences in cross-national research.
       tin, J. Martin, J. M. Rothgeb, & E. Singer (Eds.), Wi-             Management International Review, 52(3), 341–363.
       ley Sreries in Survey Methodology. Methods for testing
       and evaluating survey questionnaires. Hoboken, NJ:          Jandura, O., Peter, C., & Küchenhoﬀ, H. (2012). Die Guten
       John Wiley & Sons.                                                 ins Töpfchen, doch wer sind die Schlechten? Ein Ver-
                                                                          gleich verschiedener Strategien der Datenbereinigung
Fawcett, T. (2006). An introduction to ROC analysis. Pattern              [Picking the good ones, but which are the bad ones?
       Recognition Letters, 27(8), 861–874. doi:10 . 1016 / j .           Comparing diﬀerent strategies of cleaning data]. 14th
       patrec.2005.10.010                                                 annual conference of the DGPuK methods group, Sept.
                                                                          27.-29., Zürich, Swiss.
Fazio, R. H. (1990). A practical guide to the use of response
       latency in social psychological research. In C. Hen-        Johnson, J. A. (2005). Ascertaining the validity of individ-
       drick & M. S. Clark (Eds.), Review of Personality and              ual protocols from web-based personality inventories.
       Social Psychology: Vol. 11. Research methods in per-               Journal of Research in Personality, 39(1), 103–129.
       sonality and social psychology (pp. 74–97). Newbury                doi:10.1016/j.jrp.2004.09.009
       Park: Sage.
                                                                   Jong, M. G. d., Steenkamp, J.-B. E. M., Fox, J.-P., & Baum-
Fowler, F. J. (2009). Survey research methods (4th ed.) In                gartner, H. (2008). Using item response theory to mea-
       Applied Social Research Methods Series (Vol. 1). Los               sure extreme response style in marketing research: A
       Angeles: Sage.                                                     global investigation. Journal of Marketing Research,
                                                                          45(1), 104–115. doi:10.1509/jmkr.45.1.104
Franzén, M. (2011). Nonattitudes/pseudo-opinions: Deﬁni-
       tional problems, critical variables, cognitive compo-       Katz, D. (1968). Consistency for What? The Functional
       nents and solutions. (C/D Extended Essay No. 14). Re-              Approach. In R. P. Abelson, E. E. Aronson, W. J.
       trieved from http://www.diva- portal.org/smash/get/                McGuire, T. M. Newcomb, M. J. Rosenberg, & P. H.
       diva2:1032161/FULLTEXT01.pdf                                       Tannenbaum (Eds.), Theories of cognitive consistency
                                                                          (pp. 179–191). Chicago: McNally.
Furnham, A., Hyde, G., & Trickey, G. (2013). On-line ques-
       tionnaire completion time and personality test scores.      Kemper, C. J. & Menold, N. (2014). Nuisance or remedy?
       Personality and Individual Diﬀerences, 54(6), 716–                 The utility of stylistic responding as an indicator of
       720. doi:10.1016/j.paid.2012.11.030                                data fabrication in surveys. Methodology, 10(3), 92–
                                                                          99. doi:10.1027/1614-2241/a000078
Goldsmith, R. E. (1989). Reducing spurious response in a
       ﬁeld survey. The Journal of Social Psychology, 129(2),      Klirs, E. G. & Revelle, W. (1986). Predicting variability from
       201–212. doi:10.1080/00224545.1989.9711721                         perceived situational similarity. Journal of Research in
                                                                          Personality, 20(1), 34–50.
Göritz, A. S. (2004). The impact of material incentives on
       response quantity, response quality, sample composi-        Konstan, J. A., Rosser, B. R. S., Ross, M. W., Stanton, J., &
       tion, survey outcome, and cost in online access panels.            Edwards, W. M. (2005). The story of subject naught:
       International Journal of Market Research, 46(3), 327–              A cautionary but optimistic tale of Internet survey re-
       345.                                                               search. Journal of Computer-Mediated Communica-
                                                                          tion, 10(2). doi:10.1111/j.1083-6101.2005.tb00248.x
Greszki, R., Meyer, M., & Schoen, H. (2015). Exploring the
       eﬀects of removing “too fast” responses and respon-         Kreuter, F. (2013). Improving surveys with paradata: Intro-
       dents from web surveys. Public Opinion Quarterly,                  duction. In F. Kreuter (Ed.), Improving surveys with
       79(2). doi:10.1093/poq/nfu058

<a id="page-017"></a>

## PDF page 17

<a id="p017-b001"></a>

<!-- p017-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS  245

<a id="p017-b002"></a>

<!-- p017-b002 -->
paradata: Analytic uses of process information (pp. 1–    Mahalanobis, P. C. (1936). On the generalised distance in
       9). Hoboken, NJ: John Wiley & Sons.                              statistics. In Proceedings of the National Institute of
Krosnick, J. A. (1991). Response strategies for coping with             Sciences of India (Vol. 2, 1, pp. 49–55).
       the cognitive demands of attitude measures in surveys.
       Applied Cognitive Psychology, 5(3), 213–236. doi:10.      Malhotra, N. (2008). Completion time and response order ef-
       1002/acp.2350050305                                              fects in web surveys. Public Opinion Quarterly, 72(5),
Krosnick, J. A. (1999). Survey research. Annual Review of               914–934.
       Psychology, 50(1), 537–567. doi:10 . 1146 / annurev .
       psych.50.1.537                                            Marsden, P. V. & Wright, J. D. (Eds.). (2010). Handbook of
Krosnick, J. A. & Alwin, D. F. (1988). A test of the form-              survey research (2nd ed.). Bingley: Emerald.
       resistant correlation hypothesis: Ratings, rankings, and
       the measurement of values. Public Opinion Quarterly,      Meade, A. W. & Craig, S. B. (2012). Identifying careless re-
       52(4), 526–538. doi:10.2307/2749259                              sponses in survey data. Psychological Methods, 17(3),
Krosnick, J. A. & Fabrigar, L. R. (2003). ”Don’t Know“ and              437–455. doi:10.1037/a0028085
       ”No Opinion“ responses: What they mean, Why they
       occur, and how to discourage them. Paper presented to     Menold, N. & Kemper, C. J. (2014). How do real and
       the Workshop on Item Non-response and Data Quality               falsiﬁed data diﬀer? Psychology of survey response
       in Large Social Surveys, Basil, Switzerland, 10/2003.            as a source of falsiﬁcation indicators in face-to-face
Kuhn, D. (1991). The skills of argument. Cambridge: Cam-                surveys. International Journal of Public Opinion Re-
       bridge Univ. Press.                                              search, 26(1), 41–65. doi:10.1093/ijpor/edt017
Kurtz, J. E. & Parrish, C. L. (2001). Semantic response con-
       sistency and protocol validity in structured personal-    Moran, G. & Cutler, B. L. (1997). Bogus publicity items
       ity assessment: The case of the NEO-PI-R. Journal of             and the contingency between awareness and media-
       Personality Assessment, 76(2), 315–332. doi:10.1207/             induced pretrial prejudice. Law and Human Behavior,
       S15327752JPA7602_12                                              21(3), 339–344. doi:10.1023/A:1024846917038
Kwak, N. & Radler, B. (2002). A comparison between mail
       and web surveys: Response pattern, respondent proﬁle,     Musch, J. & Reips, U.-D. (2000). A brief history of Web ex-
       and data quality. Journal of Oﬃcial Statistics, 18(2).           perimenting. In M. H. Birnbaum (Ed.), Psychological
       Retrieved from http://www.barold.com/www/JOS%                    experiments on the internet (pp. 61–87). San Diego,
       20article.pdf                                                    CA: Academic Press.
Lavrakas, P. (2008). Encyclopedia of survey research meth-
       ods. Thousand Oaks, CA: Sage.                             Nichols, D. S., Greene, R. L., & Schmolck, P. (1989). Crite-
Leiner, D. J. (2016a). Our research’s breadth lives on conve-           ria for assessing inconsistent patterns of item endorse-
       nience samples: A case study of the online respondent            ment on the MMPI: Rationale, development, and em-
       pool “SoSci Panel”. Studies in Communication | Media             pirical trials. Journal of Clinical Psychology, 45(2),
       (SCM), 5(4), 367–396.                                            239–250. doi:0.1002/1097-4679(198903)45:2<239::
Leiner, D. J. (2016b). Stabilität öﬀentlicher Meinung. Wie              AID-JCLP2270450210>3.0.CO;2-1
       der Charakter einer Streitfrage den Einﬂuss der Me-
       dien begrenzt. Dissertation. Wiesbaden, DE: Springer      Olson, K. & Parkhurst, B. (2013). Collecting paradata for
       VS.                                                              measurement error evaluations. In F. Kreuter (Ed.), Im-
Leiner, D. J. & Doedens, S. (2010). Test-Retest-Reliabilität            proving surveys with paradata: Analytic uses of pro-
       in der Forschungspraxis der Online-Befragung. In N.              cess information (pp. 43–72). Hoboken, NJ: John Wi-
       Jackob, T. Zerback, O. Jandura, & M. Maurer (Eds.),              ley & Sons.
       Methoden und Forschungslogik der Kommunikation-
       swissenschaft: Vol. 6. Das Internet als Forschungsin-     Oppenheimer, D. M., Meyvis, T., & Davidenko, N. (2009).
       strument und -gegenstand in der Kommunikationswis-               Instructional manipulation checks: Detecting satisﬁc-
       senschaft (pp. 316–331). Köln: Halem.                            ing to increase statistical power. Journal of Exper-
Lim, J. & Butcher, J. N. (1996). Detection of faking on                 imental Social Psychology, 45(4), 867–872. doi:10 .
       the MMPI–2: Diﬀerentiation among faking-bad, de-                 1016/j.jesp.2009.03.009
       nial, and claiming extreme virtue. Journal of Personal-
       ity Assessment, 67(1), 1–25. Retrieved from 10.1207/      Osborne, J. W. (2013). Best practices in data cleaning: A
       s15327752jpa6701_1                                               complete guide to everything you need to do before and
                                                                        after collecting your data. Los Angeles, CA: Sage.

<a id="p017-b003"></a>

<!-- p017-b003 -->
Payne, S. L. (1950). Thoughts about meaningless questions.
                                                                        Public Opinion Quarterly, 14(4), 687–696.

<a id="p017-b004"></a>

<!-- p017-b004 -->
Payne, S. L. (1980). The art of asking questions. Princeton,
                                                                        N.J.: Princeton Univ. Press.

<a id="p017-b005"></a>

<!-- p017-b005 -->
Pine, D. E. (1995). Assessing the validity of job ratings: An
                                                                        empirical study of false reporting in task inventories.
                                                                        Public Personnel Management, 24(4), 451–460.

<a id="p017-b006"></a>

<!-- p017-b006 -->
Revilla, M. & Ochoa, C. (2014). What are the links in
                                                                        a Web survey among response time, quality, and
                                                                        auto-evaluation of the eﬀorts done? Social Science

<a id="page-018"></a>

## PDF page 18

<a id="p018-b001"></a>

<!-- p018-b001 -->
246  DOMINIK J. LEINER

<a id="p018-b002"></a>

<!-- p018-b002 -->
Computer Review, 33(1), 97–114. doi:10 . 1177 /          Stieger, S. & Reips, U.-D. (2010). What are participants do-
       0894439314531214                                                ing while ﬁlling in an online questionnaire: A paradata
Rogers, F. & Richarme, M. (2009). The honesty of on-                   collection tool and an empirical study. Computers in
       line survey respondents: Lessons learned and pre-               Human Behavior, 26(6), 1488–1495. doi:10 . 1016 / j .
       scriptive remedies. Retrieved from https : / / www .            chb.2010.05.013
       decisionanalyst.com/whitepapers/onlinerespondents/
Schendera, C. F. G. (2007). Datenqualität mit SPSS.             Sue, V. M. & Ritter, L. A. (2012). Conducting online surveys
       München: Oldenbourg.                                            (2nd ed.). Los Angeles: Sage.
Schneider, E. E., Schönfelder, S., Wolf, M., & Wessa,
       M. (2017). Krank und gestresst? Subjektiv erlebter       Van Vaerenbergh, Y. & Thomas, T. D. (2012). Response
       Stress in gesunden und klinischen Populationen: Va-             styles in survey research: A literature review of an-
       lidierung, Eigenschaften und Populationsunterschiede            tecedents, consequences, and remedies. International
       einer Deutschen Version der Perceived Stress Scale              Journal of Public Opinion Research, 25(2), 195–217.
       [Sick and stressed out? Validation, psychometric prop-          doi:10.1093/ijpor/eds021
       erties and group diﬀerences of a German Version of
       the Perceived Stress Scale in both healthy and clinical  Wang, R. Y. & Strong, D. M. (1996). Beyond accuracy: What
       samples]. Poster presented at the 10th Conference of            data quality means to data consumers. Journal of Man-
       the German Psychological Society (DGPs), Chemnitz,              agement Information Systems, 12(4), 5–33.
       Germany.
Schneider, K. C. (1985). Uninformed response rates in sur-      Weisberg, H. F. (2009). The total survey error approach: A
       vey research: New evidence. Journal of Business Re-             guide to the new science of survey research. Chicago,
       search, 13(2), 153–162.                                         IL: University of Chicago Press.
Schonlau, M. & Toepoel, V. (2015). Straightlining in Web
       survey panels over time. Survey Research Methods,        Woods, C. M. (2006). Careless responding to reverse-worded
       9(2), 125–137. doi:10.18148/srm/2015.v9i2.6128                  items: Implications for conﬁrmatory factor analysis.
Schuman, H. & Presser, S. (1980). Public opinion and public            Journal of Psychopathology and Behavioral Assess-
       ignorance: The ﬁne line between attitudes and nonat-            ment, 28(3), 186–191. doi:0.1007/s10862-005-9004-7
       titudes. American Journal of Sociology, 85(5), 1214–
       1225.                                                    Yan, T. & Tourangeau, R. (2008). Fast times and easy ques-
Selm, M. v. & Jankowski, N. W. (2006). Conducting online               tions: The eﬀects of age, experience and question com-
       surveys. Quality and Quantity, 40(3), 435–456. doi:10.          plexity on web survey response times. Applied Cogni-
       1007/s11135-005-8081-8                                          tive Psychology, 22(1), 51–68. doi:10.1002/acp.1331
Shin, E., Johnson, T. P., & Rao, K. (2012). Survey mode
       eﬀects on data quality: Comparison of web and mail
       modes in a US national panel survey. Social Sci-
       ence Computer Review, 30(2), 212–228. doi:10.1177/
       0894439311404508
Shoemaker, P. J., Eichholz, M., & Skewes, E. A. (2002). Item
       nonresponse: Distinguishing between don’t know and
       refuse. International Journal of Public Opinion Re-
       search, 14(2), 193–201.
Slomczynski, K. M., Powalko, P., & Krauze, T. (2017). Non-
       unique Records in International Survey Projects: The
       Need for Extending Data Quality Control. Survey Re-
       search Methods, 11(1), 1–16. doi:10.18148/srm/2017.
       v11i1.6557
Sniderman, P. M. & Bullock, J. (2004). A consistency theory
       of public opinion and political choice: The hypothesis
       of menu dependance. In W. E. Saris & P. M. Sniderman
       (Eds.), Studies in public opinion: Attitudes, nonatti-
       tudes, measurement error and change (pp. 337–357).
       Princeton: Princeton Univ. Press.

<a id="page-019"></a>

## PDF page 19

<a id="p019-b001"></a>

<!-- p019-b001 -->
TOO FAST, TOO STRAIGHT, TOO WEIRD: NON-REACTIVE INDICATORS FOR MEANINGLESS DATA IN INTERNET SURVEYS                                247

<a id="p019-b002"></a>

<!-- p019-b002 -->
Appendix A

<a id="p019-b003"></a>

<!-- p019-b003 -->
Table A1
Cross-correlation between diﬀerent data quality indicators (study 2)

<a id="p019-b004"></a>

<!-- p019-b004 -->
Indicator                           1.a 1.b 2.a 2.b 3.a 3.b 4.a 4.b 5.a 5.b

<a id="p019-b005"></a>

<!-- p019-b005 -->
1.a Missing Data (absolute)                                .75 .06 .07 −.04 −.08 .04 −.01 .10 .22

<a id="p019-b006"></a>

<!-- p019-b006 -->
1.b Missing Data (weighted)         .75                    .11 .13 −.02 −.11 .01 −.04 .18 .28

<a id="p019-b007"></a>

<!-- p019-b007 -->
2.a Straightlining (within scale SD) .06 .11               .78 −.37 −.67 −.11 −.71 .12 .17

<a id="p019-b008"></a>

<!-- p019-b008 -->
2.b Patterns (second derivation)    .07 .13 .78                       −.22 −.58 −.15 −.68 .13 .19

<a id="p019-b009"></a>

<!-- p019-b009 -->
3.a Avg. Item Dst. f. Sample Mean −.04 −.02 −.37 −.22                 .44 −.37 .31 −.05 −.07

<a id="p019-b010"></a>

<!-- p019-b010 -->
3.b Mahalanobis Dst. f. Spl. Mean −.08 −.11 −.67 −.58 .44                     .07 .86 −.11 −.17

<a id="p019-b011"></a>

<!-- p019-b011 -->
4.a Even-odd consist: (split-half)  .04 .01 −.11 −.15 −.37 .07                             .13 −.01 −.02

<a id="p019-b012"></a>

<!-- p019-b012 -->
4.b Intra-scale residuals (incons.) −.01 −.04 −.71 −.68 .31 .86 .13                        −.09 −.13

<a id="p019-b013"></a>

<!-- p019-b013 -->
5.a Fast Completion (absolute time) .10 .18 .12 .13 −.05 −.11 −.01 −.09                              .80

<a id="p019-b014"></a>

<!-- p019-b014 -->
5.b Fast Completion (index)         .22 .28 .17 .19 −.07 −.17 −.02 −.13 .80

<a id="p019-b015"></a>

<!-- p019-b015 -->
N = 10901. The table gives rank correlations (Spearman), as the absolute value of an indicator and its distribution is irrelevant
for removal by cut-oﬀ (threshold).

<a id="p019-b016"></a>

<!-- p019-b016 -->
Table A2
Instructions in studies 1 and 2

<a id="p019-b017"></a>

<!-- p019-b017 -->
Sub-condition        Instruction

<a id="p019-b018"></a>

<!-- p019-b018 -->
Rushing (1)a         Please complete this questionnaire as fast as possible.

<a id="p019-b019"></a>

<!-- p019-b019 -->
Rushing (2)a         Please try and reach the questionnaire’s end as quickly as possible.

<a id="p019-b020"></a>

<!-- p019-b020 -->
Careless responding (1) Please take as little care as possible in doing this questionnaire. Do this questionnaire
                                deliberately carelessly.

<a id="p019-b021"></a>

<!-- p019-b021 -->
Careless responding (2) Please imagine that you’re not interested in the questions, but your only interest is to
                                attend the lottery.

<a id="p019-b022"></a>

<!-- p019-b022 -->
Intended faking (1)  Please imagine that you’re not interested in the questions, but your only interest is to
                     attend the lottery – yet make your answers look authentic.

<a id="p019-b023"></a>

<!-- p019-b023 -->
Intended faking (2)  Please disclose as little as possible about you and your opinion.

<a id="p019-b024"></a>

<!-- p019-b024 -->
The instructions, like the questionnaire, were in German.  a The “rushing” instructions were only employed in study 1, not in
study 2.

<a id="page-020"></a>

## PDF page 20

<a id="p020-b001"></a>

<!-- p020-b001 -->
248  DOMINIK J. LEINER

<a id="p020-b002"></a>

<!-- p020-b002 -->
Appendix B
             Practical Application – Data Cleaning
The identiﬁcation of meaningless data and the choice of how
to handle such records is part of a larger data cleaning pro-
cess. Step 1 of this process usually removes ineligible cases
where respondents are not part of the population under re-
search. In step 2 records may be removed for which impor-
tant questions have not been answered: dropouts and records
with substantial item non-response. The analytic value of in-
complete cases is usually limited to estimating self-selection
biases and the identiﬁcation of problematic questions. Step
3 is the removal of multiple submissions by the same re-
spondents (Bauermeister et al., 2012; Bowen et al., 2008;
Konstan et al., 2005) or submissions for the same analy-
sis unit from diﬀerent respondents (data doublets). Mul-
tiple submission is often considered a minor problem, be-
cause doing the same survey twice is very unattractive in
non-/low-incentivised, lengthy Internet surveys (Birnbaum,
2003, p. 372; Göritz, 2004). Should a study provoke multi-
ple submissions, various techniques help with their identiﬁ-
cation (Musch & Reips, 2000). Data doublets are rarely an
issue when the research units are respondents (Slomczynski,
Powalko, & Krauze, 2017), but studies researching organiza-
tions (Hardeman, 2013) or households typically need dedu-
plication and merging strategies to cope with heterogeneous
reports on the same unit. Step 4 might identify and handle
cases with meaningless data, which is the focus of this pa-
per. Depending on the applied statistic methods, step 5 is to
remove extreme outliers that would disproportionally skew
statistical analyses and/or remove outlier responses from oth-
erwise valid cases (for a discussion “to remove or not to re-
move” records in representative samples see Osborne, 2013,
p. 165). The steps’ order may vary throughout studies, and
data cleaning may include fewer or further steps.
