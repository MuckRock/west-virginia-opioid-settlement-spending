# west-virginia-opioid-settlement-spending






## ETL
1. Data started as raw, which I reviewed by hand. 
2. In `1_merge_and_remove_duplicates.R`, I removed duplicates, effectively merging duplicates into one single transaction each place. I sent this to `processed` as `merged_and_removed_duplicates_manual_review`
3. Then I reviewed the data with SP and reach out to local governments with duplicate data. Two were indeed duplicates, so those can stay the same
4. With the new reviewed data, I had two add to counties back in: Huntington and Wayne. I did this in `2_add_duplicates_back.R`
5. The final result is data reviewed and checked, with confirmed duplicates removed, which I sent again to `processed` as the dataframe ready for analysis called `analysis.df.csv`