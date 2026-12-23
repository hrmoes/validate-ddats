# Input data (not included)

The patient data are not part of this repository. The anonymized dataset is available
from the corresponding author upon reasonable request. The code expects four
semicolon-separated files in this folder. Values are in Dutch, as collected; decimal
values in `validate_cases.csv` use a decimal comma.

## `validate_cases.csv`: one row per patient (N = 250)

| column | content |
|---|---|
| `record` | study number |
| `imp_filter` | 1 = hybrid case with imputed values (sensitivity analyses only), 0 = complete case |
| `retro_hybrid` | 1 = one of the 40 cases from the retrospective chart review, empty otherwise |
| `center` | participating center, A-D; empty for the 40 cases from the retrospective chart review |
| `expertpanel` | expert panel verdict (reference standard): eligible / not eligible for referral |
| `geslacht`, `leeftijd`, `ziekteduur` | sex, age (years), disease duration (years) |
| `partner`, `mantelzorg`, `woonsit` | living with a partner, informal caregiver, living situation |
| `comorbid` | comorbidity present |
| `inname_freq` | levodopa intake frequency (doses per day) |
| `ledd_jost`, `ledd_esselink` | LEDD (mg/day), conversion factors of Jost et al. (primary) and Esselink et al. |
| `levodopa`, `dopamine_agonist`, `mao_inhib`, `comt_inhib`, `amantadin`, `trihexi` | medication use per class |
| `resp_fluc` | response fluctuations: none / predictable / unpredictable |
| `therresis_trem` | therapy-resistant tremor |
| `dyskin_hinder`, `dyskin_uur_per_dag` | troublesome dyskinesia; hours per day |
| `off_period`, `off_period_uur_per_dag` | off periods; hours per day |
| `adl_beperk` | limitation in activities of daily living (none / mild / moderate / severe) |
| `vis_hal`, `imp_cont`, `depressie`, `dysartrie_on`, `freezing_on`, `balansst_on`, `park_dement` | visual hallucinations, impulse control disorder, depression, dysarthria (on), freezing (on), balance disorder (on), dementia |
| `geschikt_verwijzer` | judgment of the treating health care professional on referral |
| `nms_quest`, `nms_missing`, `nms_4`, `nms_21` | NMS-Quest total score, number of missing items, item 14 (hallucinations) and item 21 (falling) |
| `pdq_1` ... `pdq_10`, `pdq_tot`, `pdq_missing` | PDQ items, total score, number of missing items |

## `cci.csv`

`record`, `cci` (Charlson Comorbidity Index, total score).

## `expert_ratings.csv`

`record`, `expert_1` ... `expert_5`: individual verdict of each expert before the
consensus meeting (`ja` / `nee`), for the 164 complete cases. The expert numbers do
not follow the order of the authors or of Supplementary Table 3.

## `retrospective_cohort.csv`

`gender`, `age`, `dis_dur_rounded`, `intake_freq`, `ledd_jost` for the 101 patients of
the retrospective chart review (Supplementary Note 4).

## Files written by the code

`01_main_analysis.ipynb` writes `clean_validate.csv`, `cal_plot_exact.csv`,
`cal_plot_all_exact.csv`, `table_c1_cohort_comparison.csv` and
`table_d1_center_characteristics.csv` to this folder, and the figures to `figures/`.
