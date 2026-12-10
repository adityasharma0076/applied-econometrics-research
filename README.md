# Applied Econometrics & Statistical Modelling

Aditya Sharma | ECN702 coursework, Toronto Metropolitan University, 2026. AI-assisted portfolio adaptation of original Stata execution logs.

Five empirical studies covering 271,213 observations across distinct datasets (not a pooled sample).

![Research dashboard](Statistical_Research_Dashboard.png)

## Findings
- Fertility: OLS estimates a 5.39-week difference; controlled IV estimates 5.82 fewer weeks. Causal interpretation requires instrument validity.
- Movies: the controlled OLS coefficient is -0.00332 log points per million attendees; surrounding-week IV is not significant at 5%. Instrument validity is not established by significance.
- Smoking: the unadjusted probability difference is -7.76 percentage points, versus -4.72 after controls. Logit and probit coefficients are not probability changes.
- Policy: the violent-crime coefficient moves from -0.443 in pooled OLS to -0.028 with state and year effects (p=0.495). This illustrates sensitivity to confounding, not proof of no effect.
- Employment: the unadjusted callback difference is -3.20 percentage points. Interaction models require careful interpretation; the female main effect is omitted in one original specification.

## Repository contents
- Research report and dashboard
- Selected reconstructed Stata commands
- Recorded focal coefficients in CSV
- Data sources and validation notes

## Reproduction
Obtain the exact datasets listed in DATA_SOURCES.md, place them in the Stata working directory, and run the do-file. Compare results to the CSV. Code has not been executed; original datasets are missing. The CSV is a transcription, not newly fitted models.
