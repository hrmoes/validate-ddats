# External validation of D-DATS: analysis code

Analysis code for the manuscript *External validation of D-DATS for device-aided therapy
referral in Parkinson's disease* (VALIDATE study), which compares the Device-Aided
Therapy Screening tool (D-DATS) with the 5-2-1 criteria and MANAGE-PD in a Dutch
multicenter cohort (N = 250; primary analysis on 164 complete cases), with an expert
panel verdict as reference standard.

The D-DATS calculator itself is available at www.d-dats.com.

## Contents

| file | what it produces |
|---|---|
| `01_main_analysis.ipynb` | Tables 1-3, Figures 2, 3 and 5, Supplementary Figs. 2-6, Supplementary Tables 6-11, Supplementary Notes 1 and 3-6, the inter-rater reliability of the expert panel, the O/E ratio, and the data file for the calibration analysis |
| `Calibration_Analysis_R.ipynb` | calibration slope and intercept (`val.prob.ci.2`, CalibrationCurves), recalibrated model |
| `figure4_calibration.R` | Figure 4 (called from the R notebook) |
| `thesis.mplstyle` | figure style used by the Python notebook |
| `requirements.txt`, `R_packages.txt` | software versions used for the reported results |
| `data/README.md` | the input files the code expects |
| `LICENSE` | PolyForm Noncommercial License 1.0.0 |

## Outputs

Both notebooks are saved with their outputs, so the results can be checked against
the manuscript without the data. The outputs contain summary statistics and figures,
no patient-level rows. One figure (Supplementary Fig. 5) plots the D-DATS score of each
case with the expert panel verdict, as in the manuscript.

## Data

The patient data are **not** included. The anonymized dataset is available from the
corresponding author upon reasonable request. `data/README.md` lists the input files
and their columns.

## How to run

1. Python 3.13: `pip install -r requirements.txt`.
2. Put the input files in `data/` and run `01_main_analysis.ipynb` from this folder.
   It writes `data/cal_plot_exact.csv` and `data/cal_plot_all_exact.csv`, and the
   figures to `figures/`.
3. R 4.5 with the packages in `R_packages.txt`: run `Calibration_Analysis_R.ipynb`
   (IRkernel), or `Rscript figure4_calibration.R` for Figure 4 alone.

Random seeds are fixed (42) for the Monte Carlo simulation and all bootstrap
procedures, so a run with the same data and versions reproduces the reported numbers.

## Steps outside this code

- **LEDD** was calculated per patient in a spreadsheet, with the conversion factors of
  Jost et al. (2023; primary) and Esselink et al. (2004); Supplementary Note 1 and
  Supplementary Table 2. The input file carries the result.
- **Hybrid cases** (46 incomplete prospective cases with imputed values and 40 cases
  from a retrospective chart review; sensitivity analyses only) were constructed before
  the expert panel assessed them, partly in SPSS and partly by hand (Supplementary
  Note 4). They are not reproducible from code.
- **Figure 1** (participant flow) and **Supplementary Fig. 1** (assessment procedure)
  are diagrams and not produced here.

## AI use

AI-assisted tools were used for support in writing the analysis code. The authors take
full responsibility for its content.

## License

PolyForm Noncommercial License 1.0.0, see `LICENSE`. Any noncommercial use is permitted,
including rerunning and adapting the analysis.

## Citation

Moes HR, Buskens E, Portman A, et al. External validation of D-DATS for device-aided
therapy referral in Parkinson's disease. medRxiv [Preprint]. 2026 Dec 29.
https://doi.org/10.64898/2026.12.28.26371595
