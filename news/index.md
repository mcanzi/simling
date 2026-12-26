# Changelog

## simling 0.2.1

- [`?tobi_agreement`](https://mcanzi.de/simling/reference/tobi_agreement.md)
  gives the agreement on pitch accents in English ToBI that Pitrelli,
  Beckman and Hirschberg (1994) report: 81% on whether a word is
  accented and 68% on the exact label. The page gave their figures for
  all tones together.
- [`?turn_taking`](https://mcanzi.de/simling/reference/turn_taking.md)
  no longer says that gaps cluster just above zero in every language,
  and
  [`?reading_skipping`](https://mcanzi.de/simling/reference/reading_skipping.md)
  no longer says that length and predictability do not interact. Both
  now describe the data.
- The examples of
  [`?disfluencies`](https://mcanzi.de/simling/reference/disfluencies.md),
  [`?passives`](https://mcanzi.de/simling/reference/passives.md),
  [`?price_f2`](https://mcanzi.de/simling/reference/price_f2.md) and
  [`?rhythm_metrics`](https://mcanzi.de/simling/reference/rhythm_metrics.md)
  print every result. One result in each was computed but not shown.
- The examples of
  [`?naming_pilot`](https://mcanzi.de/simling/reference/naming_pilot.md)
  and
  [`?dgs_iconicity`](https://mcanzi.de/simling/reference/dgs_iconicity.md)
  fit the model that the page states, so their estimates can be compared
  with the true values.
- [`?accent`](https://mcanzi.de/simling/reference/accent.md),
  [`?language_attitudes`](https://mcanzi.de/simling/reference/language_attitudes.md),
  [`?reading_skipping`](https://mcanzi.de/simling/reference/reading_skipping.md),
  [`?speech_to_song`](https://mcanzi.de/simling/reference/speech_to_song.md),
  [`?tobi_agreement`](https://mcanzi.de/simling/reference/tobi_agreement.md)
  and
  [`?turn_taking`](https://mcanzi.de/simling/reference/turn_taking.md)
  give all parameters of the true model.
  [`?acceptability`](https://mcanzi.de/simling/reference/acceptability.md)
  says how the thresholds of
  [`ordinal::clmm()`](https://rdrr.io/pkg/ordinal/man/clmm.html) relate
  to the true ones.
- [`?german_relatives`](https://mcanzi.de/simling/reference/german_relatives.md)
  and
  [`?reading_skipping`](https://mcanzi.de/simling/reference/reading_skipping.md)
  say that word length and cloze probability are drawn for each row.
- [`?dialect_survey`](https://mcanzi.de/simling/reference/dialect_survey.md),
  [`?german_relatives`](https://mcanzi.de/simling/reference/german_relatives.md),
  [`?hungarian_harmony`](https://mcanzi.de/simling/reference/hungarian_harmony.md),
  [`?korean_stops`](https://mcanzi.de/simling/reference/korean_stops.md),
  [`?messy_export`](https://mcanzi.de/simling/reference/messy_export.md),
  [`?price_f2`](https://mcanzi.de/simling/reference/price_f2.md) and
  [`?pupil_noise`](https://mcanzi.de/simling/reference/pupil_noise.md)
  describe their columns and parameters more exactly.
- Fuks (2023), Macmillan and Creelman (2005) and Pitrelli, Beckman and
  Hirschberg (1994) have a DOI.
- The data sets are the same as in 0.2.0. The tests compare the help
  pages, the README and the website index with the data, and detect any
  change to the values.

## simling 0.2.0

CRAN release: 2026-12-19

- simling 0.1.0 is on CRAN (7 December 2026), and the README installs it
  from there.
- The description spells out electroencephalography (EEG), as CRAN
  asked.
- `citation("simling")` gives the CRAN DOI,
  10.32614/CRAN.package.simling.
- New hex logo: a photo of painted paper lanterns under the evening sky.
- [`?vowel_duration`](https://mcanzi.de/simling/reference/vowel_duration.md)
  cites the vowel duration simulation in Winter (2019, section 15.2)
  that the data set is based on.
- New data set `fuzzy_contrasts`: articulatory trajectories (linear
  discriminant values from ultrasound images) of GOOSE and FOOT before
  /l/ in four morphological contexts in Southern British English, after
  Strycharczuk and Scobbie (2017). Durations and the numbers of speakers
  with each contrast follow the paper.
- [`?disfluencies`](https://mcanzi.de/simling/reference/disfluencies.md),
  [`?rhythm_metrics`](https://mcanzi.de/simling/reference/rhythm_metrics.md)
  and [`?word_order`](https://mcanzi.de/simling/reference/word_order.md)
  now cite Di Napoli (2020), Rathcke and Smith (2015) and Dryer (2013)
  in the text.
- README: simling has 57 data sets from 20 branches of linguistics.
- [`?speech_to_song`](https://mcanzi.de/simling/reference/speech_to_song.md)
  cites Rathcke, Falk and Dalla Bella (2024) in the text, for the rating
  scale and the report of the repetition at which the illusion starts.
  [`?do_support`](https://mcanzi.de/simling/reference/do_support.md)
  gives the year of Ellegård (1953).
- The scripts in `data-raw/` share the factor, ID and UTF-8 helpers in
  `data-raw/helpers.R`. They reproduce the data exactly.
- The pkgdown site takes its theme from the stylesheet of mcanzi.de,
  `https://mcanzi.de/css/pkgdown.css`, and the README figure uses the
  same colours.

## simling 0.1.2

- The scripts in `data-raw/` use the tidyverse throughout: purrr instead
  of loops and apply functions, joins and `case_when()` instead of index
  lookups, and stringr instead of base string functions. They reproduce
  the data exactly. `data-raw/session_info.txt` lists the R and package
  versions used.
- `german_plurals$article`, `korean_stops$vot` and
  `mandarin_tones$duration` no longer carry a stray `names` attribute.
  Their values are unchanged.
- [`?price_f2`](https://mcanzi.de/simling/reference/price_f2.md),
  [`?visual_world`](https://mcanzi.de/simling/reference/visual_world.md)
  and
  [`?mandarin_tones`](https://mcanzi.de/simling/reference/mandarin_tones.md)
  give the SD of the AR(1) innovations as well as the SD of the
  residuals.
- [`?iterated_learning`](https://mcanzi.de/simling/reference/iterated_learning.md)
  gives the starting number of distinct words in each condition, the
  size of its decline and its variation between chains.
- [`?lexical_decision_l2`](https://mcanzi.de/simling/reference/lexical_decision_l2.md)
  gives the range of `length` in the data (3 to 12).
- [`?reading_skipping`](https://mcanzi.de/simling/reference/reading_skipping.md)
  says that first fixations are log-normal around the values from Rayner
  et al. (2011).
- Help pages cite in the text all of the works they list, and reference
  lists are in alphabetical order. The two Ehret and Taboada (2021)
  works are now 2021a and 2021b. The scripts in `data-raw/` cite the
  same works as their help pages.
- New titles:
  [`?lexical_accuracy`](https://mcanzi.de/simling/reference/lexical_accuracy.md)
  (“Italian lexical decision accuracy”),
  [`?word_order`](https://mcanzi.de/simling/reference/word_order.md)
  (“Word order across 400 invented languages”) and
  [`?hungarian_harmony`](https://mcanzi.de/simling/reference/hungarian_harmony.md)
  (“A wug test of Hungarian vowel harmony”).
- README lists the packages needed to rebuild the data.

## simling 0.1.1

- simling can be installed from R-universe
  (<https://mcanzi.r-universe.dev>).
- New data set `web_registers`: 16 lexico-grammatical features in 480
  texts from six web registers, for factor analysis in the style of a
  multi-dimensional analysis. Its parameters are based on the web
  register data of Ehret and Taboada (2021).
- New hex logo: an orange cut in half, in the sunset colours of
  mcanzi.de.
- [`?pupil_noise`](https://mcanzi.de/simling/reference/pupil_noise.md)
  gives the SD of the AR(1) residuals (20) as well as the SD of the
  innovations (12) used to simulate them.
- `citation("simling")` takes the version number from DESCRIPTION.

## simling 0.1.0

CRAN release: 2026-12-07

- First version, with 55 simulated data sets: 53 from 20 branches of
  linguistics, a meta-analysis and a messy export for data cleaning.
- [`simling_datasets()`](https://mcanzi.de/simling/reference/simling_datasets.md)
  lists the data sets with their branch, language, size, response and
  topic.
- Every data set comes with the code that generated it (`data-raw/`) and
  a help page listing its variables, its true model and its references.
- Each help page has an example that fits the model the data were
  simulated from, or summarises the pattern the page describes, so its
  output can be compared with the true values. Examples that need a
  package other than base R run only when that package is installed.
