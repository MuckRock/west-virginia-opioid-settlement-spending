### Why this review protocol exists

Settlement spending data is self-reported to the West Virginia First Foundation, a nonprofit trust created to handle the settlement funds, and local governments are asked each year to categorize the type of spending for their opioid dollars into the following 19 categories. These categories map on to [West Virginia’s Memorandum of Understanding of primary and secondary categories on how settlement funds should be spent](https://wvfirst.org/wp-content/uploads/2025/09/2022.2.16-Final-MOU-Exhibits-REVISED-EX-C.pdf):

1. Naloxone or other FDA-Approved Drug to Reverse Opioid Overdoses  
2. Connections to Care  
3. Prevention Programs  
4. Treat Opioid-Use Disorder  
5. Medication-Assisted Treatment / Distribution and other Opioid-Related Treatment  
6. Support People in Treatment and Recovery  
7. Prevent Misuse of Opioids  
8. Research  
9. Law Enforcement Research  
10. Law Enforcement  
11. Leadership, Planning, and Coordination  
12. Prevent Overdose Deaths and Other Opioid-Related Injuries  
13. Expansion of Warm Hand-Off Programs and Recovery Services  
14. Treatment for Incarcerated Population  
15. First Responders  
16. Training  
17. Address the Needs of Pregnant or Parenting Women and their Families  
18. Pregnant and Postpartum Women  
19. Address the Needs of Criminal-Justice-Involved Persons

However, the categories from the MOU overlap with each other and vary in specificity. For example, “Law Enforcement Research” could be used for a spending item that is also just “Research” or just “Law Enforcement,” while “Connections to Care” could be used for an item that can also fall under “Expansion of Warm Hand-Off Programs and Recovery Services.” And almost any spending item should be able to be described as “Prevent Misuse of Opioids.” In other words, these categories were written as guiding principles for spending and not as descriptors for categorical data analysis, which makes it very hard to answer the question “Where is money going?” by taking the numbers and adding them up with the categories WVFF provides. 

WVFF also does not take responsibility for the quality of the data. Its dashboard currently reads “The data on this page was submitted directly by local governments and reflects their self-reported use of settlement funds. The West Virginia First Foundation does not verify, validate, or audit individual submissions and is not authorized to direct how funds are spent by local governments.” In MuckRock and 100 Days in Appalachia’s analysis of the data, reporters identified local governments that reported items to WVFF as “Leadership, Planning and Coordination” spending to describe paying a contractor for building a shooting range, paying officers for overtime and training a police canine. These items were not labeled “Law Enforcement” spending in the reports.

This review methodology aims to condense the spending categories into ones useful for data analysis while validating and verifying data that is being reported to the public. 

### How the methodology works 

This methodology prioritizes two main questions:
1. If we know that large sums of opioid settlement funds are being spent on law enforcement both [in West Virginia](https://westvirginiawatch.com/2026/09/15/wv-local-govs-spent-most-opioid-settlement-funds-on-police-jail-bills-ems-in-fiscal-year-2024-2025/) and [nationwide](https://kffhealthnews.org/public-health/opioid-settlements-law-enforcement-spending-states-towns-guns-narcan/), which “law enforcement” agencies are receiving money and for what uses? Law enforcement can include prosecutors, police departments and sometimes even fire or first response. Some of these agencies play a more direct role in the opioid overdose epidemic, so we should be able to be more specific about which types of law enforcement are receiving money and for what exactly.  
2. For the money not going to law enforcement, what types of programs and organizations are being funded? Rather than drill down into very specific categories that make the review process more time-consuming and potentially less solid, we rely on the four major categories that West Virginia University journalism professor [Ashton Marra](https://creativeartsandmedia.wvu.edu/people/ashton-marra), addiction researcher and expert [Jonathan Stoltman](https://reportingonaddiction.org/about#team) and I directed students to use an [investigative series on settlement spending](https://www.100daysinappalachia.com/the-price-of-recovery/) and taught to journalists [in four state trainings](https://docs.google.com/presentation/d/1Evtxs1UC-h-mt3-dntgg5Y2km39WdO2W/edit?slide=id.p11#slide=id.p11): treatment, recovery, harm reduction and prevention. I collapsed treatment and recovery into one category, because these programs tended to be the hardest to differentiate and often provide services that could fall into both categories.


#### Step-by-step process 

**Step 1:** Fill in the **“manual\_gen\_category”** by answering **“Is this a type of law enforcement spending**?” Read the distribution purpose and outcomes (disb\_purp and disb\_outcomes) fields and compare it to the recipient, which sometimes is the vendor and sometimes is the agency. For the couple cases where there wasn't any distribution purpose provided, you may need to look up the organization. The type of law enforcement can then fall into one of the four categories:
* Police/Sheriff: Salary, equipment or other use by a sheriff’s office or police department  
* Criminal legal: Prosecution offices or other criminal legal intervention  
* Jail bills: Spending that pays off debts from jail bills  
* Fire/EMS/First Response: Spending for any of one of these agencies, the items often include one or more because of the services they provide together  
  * When “law enforcement” is mentioned with Fire/EMS/First Response for an item, I chosen to mark those as Fire/EMS/First Response to be conservative in the numbers we reach for law enforcement  
    

**Step 2:**  Fill in the **“manual\_gen\_category”** by answering **“If this is not law enforcement spending, which of the other four categories is it**?” Again, read the distribution purpose and outcomes (disb\_purp and disb\_outcomes) fields and compare it to the recipient, which sometimes is the vendor and sometimes is the agency.
* Treatment and recovery: This is the largest and most general category of non law enforcement spending, and should include all programs that treat people using drugs directly or provide them pathways to recovery, which could be anything from Medication Assisted Treatment (MAT), to transportation to clinics or even housing.  
* Prevention: This should include all items that mention prevention directly in the “disb\_purp” or “disb\_outcome” or are prevention programs and initiatives directed at youth    
  * Family and childhood organizations are generally assumed to be prevention, unless it's clear that their services are treatment and recovery   
  * Also includes youth programs and expansion/improvement of community and family programs even buying instruments for school band, send kids to competitions, buy new stage lights for theatre, little league field improvement  
* Harm reduction: This would include needle exchange programs, safe consumption sites or programs that provide naloxone or wound care  
  * I did not include law enforcement that purchased naloxone in this category, because it more accurately fits first response to overdose calls and not general harm reduction by saturating communities with naloxone   
* Other: This includes any spending that does not obviously fit into the above categories and should be reviewed more closely    
  * "Other" currently includes towns using funds to fill emergency shortages that aren't opioid related  
  * Right now, a youth track improvement would be labeled prevention, a county that funded a pickleball court was labeled "other"

**Step 3:** If it was a type of **law enforcement and went to Sheriff/Police**, fill in this more specific set of categories sheriff’s offices and police departments specifically.
* Technology: Radios, software, cameras and any equipment that is digital or electronic.   
  * If an item was described specifically as a “radio for squad car” it was included in the more specific category for vehicles  
* Vehicle: New vehicles, service to vehicles or equipment that is described as specifically being outfitted on a vehicle.   
* Canine: Training, supplies or purchase of police canines  
* Firearm or taser: Any firearm, ammunition or taser   
* Pay or overtime: Payroll, salary, overtime pay or reimbursement for any pay of sheriffs or officers   
* Building: Upkeep, additions or purchase of building materials for facilities used by sheriffs or officers   
* Uniform or supplies: This started off as a category just for uniforms, but grew to be all supplies or materials that don’t fit into technology   
* Combined: Any combination of the previous categories or vague description like “for safety” that we won’t be able to separate for the purposes of knowing how much is spent on any part of the total. This also ensures our approach is conservative and likely underestimates totals than overestimates. 

Notes on general philosophy 
* If a decision was unclear, I applied two principles: Be conservative and undercount for law enforcement spending, especially sheriff and police, because that is the number we want to be most accurate without overestimating. The most specific category was always applied, but not assumed. For example, most radios bought for law enforcement will likely go in their vehicles. But unless the radio was deliberately described as for a vehicle, I labeled it as “technology” instead of “vehicle.”
