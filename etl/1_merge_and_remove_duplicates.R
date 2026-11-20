library(tidyverse)
library(janitor)
library(here)


# Load data ----------------------------------------------------------------------
# Raw, with supposed duplicates, data has 619 rows and 20 columns
# Our manual review has 619 rows with 23 columns - the three columns are our hand-reviewed categories
df_manual <- read_csv(here("data", "raw", "wvff_spending_report.csv"))

# Check and remove duplicates ----------------------------------------------------
# Our potential duplicates are rows that have same amount, recipient and distribution purpose
# In total, this is 112 rows
all_duplicate_rows <- df_manual |>
  group_by(amount, recipient, disb_purp) |>
  filter(n() > 1)

# So if we collapse duplicates, there are 27 total rows
# 112 - 27 = 85, which means we should lose 85 rows
duplicates <- all_duplicate_rows |>
  distinct(amount, recipient, disb_purp, .keep_all = TRUE)

# This should give us the data without the duplicate rows, and should match our math above
# Gut check: from above,  619 - 85 = 534. This df is 534 rows, amount we were expecting
removed_duplicate_df <- df_manual |>
  distinct(amount, recipient, disb_purp, .keep_all = TRUE)


# Clean up manual review columns -------------------------------------------------
# We created three columns in manual review that can now be collapsed to two
# We should also check that these values look like we'd expect

# The first thing I'd expect is that the le and non_le columns don't have any shared rows where there is a value or na in both, this should be either/or
# So there are rows with values in each, because "LE/Fire/First Reponse" that was a category in non_le review that was eventually abandoned to just leave those blank, so the le column no supercedes it
# We'll get rid of that next
# There aren't any rows though where both are na
check_review_gen <- removed_duplicate_df |>
  filter(!is.na(le) & !is.na(non_le) | is.na(le) & is.na(non_le))

# Now let's check out the le specific categories in 'if_pd_so'
# First, every Police/Sheriff row should have an extra, more specific category in if_pd_so
# This checks out
check_review_le <- removed_duplicate_df |>
  filter(le == "Police/Sheriff") |>
  filter(is.na(if_pd_so))

# Alright now let's merge these columns and prep for expert
export_df <- removed_duplicate_df |>
  mutate(
    manual_gen_category = case_when(
      # Change all "No" to "Other" to align le and non_le approach to items that couldn't be categorized
      le == "No" ~ "Other",
      # Get rid of "LE/Fire/First Reponse"
      is.na(non_le) | non_le == "LE/Fire/First Reponse" ~ le,
      .default = non_le
    )
  ) |>
  # Now that we've merged them, we can get read of le and non le
  select(-le, -non_le) |>
  rename(manual_so_pd_category = if_pd_so)

# Export for analysis and passing work to Seraphina
write.csv(
  export_df,
  here("data", "processed", "merged_and_removed_duplicates_manual_review.csv")
)
