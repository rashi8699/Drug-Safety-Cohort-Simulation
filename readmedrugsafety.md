# Drug Safety Cohort Simulation

This project simulates a cohort of 10,000 patients to analyze the safety of a drug. It generates a synthetic dataset with patient demographics (age, sex) and their exposure to a drug, simulating drug exposure and its effect on event occurrence (e.g., adverse reactions).

## Key Features

- **Cohort Simulation**: Generates a synthetic dataset of 10,000 patients with demographics (age, sex) and drug exposure information.
- **Exposure Analysis**: Simulates drug exposure and compares event rates between exposed and unexposed groups.
- **Visualizations**: Creates visualizations showing:
  - Event rates by exposure status (bar plot)
  - Age distribution by exposure status (histogram)
  
## Requirements

- **R (version 4.0 or higher)**
- **tidyverse package** (for data manipulation and plotting)

You can install the required package with:

```R
install.packages("tidyverse")
How to Use
Clone the repository to your local machine:

bash
Copy code
git clone https://github.com/yourusername/drug-safety-cohort-simulation.git
Set your working directory to the project folder in R:

R
Copy code
setwd("/path/to/drug-safety-cohort-simulation")
Run the script to generate the dataset and visualizations:

R
Copy code
source("scripts/rwd_drug_safety_analysis.R")
The generated cohort dataset will be saved as data/cohort_dataset.csv and the figures will be stored in the figures folder.

Output Files
cohort_dataset.csv: The simulated cohort dataset with patient demographics, drug exposure, and event occurrences.

event_rate_by_exposure.png: A bar plot showing the event rate for exposed vs. unexposed patients.

age_distribution_by_exposure.png: A histogram of the age distribution of patients by exposure status.