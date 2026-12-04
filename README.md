# west-virginia-opioid-settlement-spending

This repository contains data and findings for a collaboration between MuckRock and 100 Days in Appalachia.

The work is also part of the MuckRock's Data Liberation Project and it's [efforts to open open more records about how governments across the country are spending opioid settlement dollars](https://www.data-liberation-project.org/requests/opioid-settlement-spending/). More data and analysis driving the investigations of MuckRock and DLP's collaborations are cataloged in [news-team](https://github.com/MuckRock/news-team).

## Background
In West Virginia, local settlement spending data is self-reported to the West Virginia First Foundation, a nonprofit created in the state's settlement [Memorandum of Understanding](https://www.documentcloud.org/documents/28949738-west-virginia-mou-28518746/). Of the $1.06 billion in settlement funds awarded to West Virginia as December 2026, 24.5% of funds will go directly to local governments, while 72.5% of the funds are in the hands of WVFF to allocate and 3% will go to the Attorney General. This means that WVFF will decide how to allocate $760 million while local governments will direct $250 million of the settlement funds. WVFF collects spending reports from local governments and [publishes the information annually](https://wvfirst.org/qualified-settlement-fund/).

## Analysis 

### Cleaning and ETL
- The data obtained directly from WVFF as tabular extract of their PDF reports is the raw dataset that this analysis begins with and can be found in  [`data/raw/wvff_spending_report.csv`](data/raw/wvff_spending_report.csv)
- The file [`analysis/cleaning_and_quality_check.qmd`](analysis/cleaning_and_quality_check.qmd) is an intial exploration of the raw data to check for totals and potential quality problems 
- The categories used to organize data that were self-reported by local governments were manually reviewed and checked by two reporters in [`data/manual`](data/manual) where the the `methdology.md` and `decision_record.md` files documents the process used to consolidate and verify categories using the category of spending given as well as the free text fields that describe it's distrbution purpose and distribution outcomes. 
- In [`1_merge_and_remove_duplicates.R`](etl/1_merge_and_remove_duplicates.R), expenditures identified as duplicates from four local governments were removed. After consulting with those governments and documenting the responses in `decision_record.md`, the correct expenditures were added back in through [`2_add_duplicates_back.R`](etl/1_merge_and_remove_duplicates.R) 
- The final result is data reviewed by hand and checked by a second colleague, with confirmed duplicates removed, which was sent to `data/processed` as [`analysis_df.csv`](data/processed/analysis_df.csv) and is the dataframe used for analysis

### Analysis and findings 
- The analysis is itself is only grouping and summing the categories of spending overall and specific by local governments. This analysis and the findings produced for writing and reporting are in [`analysis/findings.qmd`](analysis/findings.qmd), which was built into an `index.html` file for hosting and sharing the analysis with colleagues during fact-checking
- Two data visualizations were made in Datawrapper for the story and the data used in each of those is organized in `analysis/prep_for_vis.R` and exported to the `processed` folder. 

## Caveats and limitations 
- WVFF collects spending reports from local governments and [provides the data in a dashboard](https://app.fabric.microsoft.com/view?r=eyJrIjoiMzdlMmMzMjAtYWNiNi00NjRjLTg3YjctODNhMDMwZTZmMWExIiwidCI6IjAwNzAxZDliLTkwYTItNGEyOS1hNGJlLTFmMjQ5YzE5MTczOCIsImMiOjF9), but the foundation states on the dashboard that it doesn't “verify, validate or audit” the data and “is not authorized to direct how funds are spent.”
- The data is just a snapshot of how many local governments reported their spending in a given timeframe, and likely isn’t the full picture. Because reporting by local governments isn’t audited, WVFF can’t say how many local governments haven’t reported their spending.
- The combination of self-reporting and lack of auditing by WVFF before publishing is what required the careful cleaning of data and then full re-review of over 500 expenditures by two reporters described in `data/manual` both in documentation and in the data produced 


