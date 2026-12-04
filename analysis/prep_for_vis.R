library(tidyverse)
library(janitor)
library(here)
library(tibble)

df <- read_csv(here("data", "processed", "analysis_df.csv"))

# Bar chart of total spending by category
by_category <- df |>
  group_by(manual_gen_category) |>
  summarize(total = sum(amount)) |>
  # Let's change the names to be clear for chart
  mutate(
    category = case_match(
      manual_gen_category,
      "Criminal Legal" ~ "Courts and criminal legal system",
      "Fire/EMS/First Response" ~ "Fire departments and emergency medical services",
      "Jail Bill" ~ "Regional jail bills",
      "Police/Sheriff" ~ "Police departments and sheriff's offices",
      "Prevention" ~ "Drug prevention programs",
      "Treatment and recovery" ~ "Drug treatment and recovery programs",
      .default = manual_gen_category
    )
  ) |>
  select(category, total)

# The total should match $18,922,885 from findings.qmd and does
local_total_spent <- sum(by_category$total)

write_csv(
  by_category,
  here("data", "processed", "all_categories_bar_chart.csv")
)

# Pie chart of money spent so far and funds left
# Based on MOU and emails with AG office on current funds won in lawsuits
local_share <- .245
foundation_share <- .725
ag_share <- .03
total_funds <- 1060000000
local_total_to_allocate <- local_share * total_funds
foundation_total_to_allocate <- foundation_share * total_funds

amount_left_to_spend <- local_total_to_allocate - local_total_spent

# let's make this a dataframe for Datawrapper now
total_spent_local <- data.frame(
  type = c(
    "Total amount local governments have left to spend",
    "Amount local governments have reported as spent"
  ),
  amount = c(amount_left_to_spend, local_total_spent)
)

write_csv(
  total_spent_local,
  here("data", "processed", "total_spending_pie_chart.csv")
)
