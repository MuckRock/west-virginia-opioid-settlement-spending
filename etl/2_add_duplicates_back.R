library(tidyverse)
library(janitor)
library(here)


# Load data ----------------------------------------------------------------------
# Start with raw data, because we need to add some rows back in where counties responded that the duplicated data was legit, recurring expenses
# These two are Huntington and Wayne; Hinton and Wyoming confirmed the duplicates were errors
df_raw <- read_csv(here("data", "raw", "wvff_spending_report.csv"))
# Now we want our reviewed dataset, checked by Seraphina
# Merging these two will give us our final dataset for analysis
# This currently has 534 rows
df_review <- read_csv(here(
    "data",
    "manual",
    "seraphina_check_manual_review.csv"
))

# We want to add back all of these to governments data, a total of 34 rows which was condensed into few rows in review data
duplicates_back_rows <- df_raw |>
    group_by(amount, recipient, disb_purp) |>
    filter(n() > 1) |>
    filter(
        entity_nm %in% c("City of Huntington", "Wayne County Commission")
    )

# So we condensed 34 into 8, which means we are adding back 26 so our df goes from 534 + 23 = 560 rows total
condensed_num <- duplicates_back_rows |>
    ungroup() |>
    distinct(amount, recipient, disb_purp) |>
    nrow()

# Ok so now all 34 rows have their review columns added back and are ready to be added to the main df
duplicates_with_review_rows <- duplicates_back_rows |>
    left_join(
        df_review |>
            select(
                amount,
                recipient,
                disb_purp,
                manual_gen_category,
                manual_so_pd_category,
                sp_check
            ),
        by = c("amount", "recipient", "disb_purp"),
        relationship = "many-to-one"
    )

df_analysis <- df_review |>
    anti_join(
        duplicates_with_review_rows,
        by = c("amount", "recipient", "disb_purp")
    ) |>
    bind_rows(duplicates_with_review_rows)


write_csv(df_analysis, "data/processed/analysis_df.csv")
