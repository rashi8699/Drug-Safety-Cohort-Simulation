# scripts/rwd_drug_safety_analysis.R
library(tidyverse)
set.seed(2025)

# -----------------------------
# 1️⃣ Simulate cohort dataset
# -----------------------------
N <- 10000

ages <- round(rnorm(N, mean=55, sd=15))
sex <- sample(c('F','M'), N, replace=TRUE, prob=c(0.52,0.48))
exposure <- rbinom(N,1,0.20)  # 20% exposed to drug
followup <- sample(30:365, N, replace=TRUE)

# baseline hazard and increased hazard for exposed
base_rate_per_year <- 0.05  # 5% per year
base_rate_per_day <- 1 - (1 - base_rate_per_year)^(1/365)

# exposed have greater hazard (RR = 1.5)
rr <- 1.5
prob_event <- ifelse(
  exposure == 1,
  1 - (1 - base_rate_per_day * rr)^followup,
  1 - (1 - base_rate_per_day)^followup
)

event <- rbinom(N,1,prob_event)

# create cohort tibble
cohort <- tibble(
  patient_id = 1:N,
  age = ages,
  sex = sex,
  exposure = exposure,
  followup_days = followup,
  event = event
)

# -----------------------------
# 2️⃣ Save dataset
# -----------------------------
if(!dir.exists("data")) dir.create("data")
write_csv(cohort, "data/cohort_dataset.csv")

# -----------------------------
# 3️⃣ Create and save figures
# -----------------------------
if(!dir.exists("figures")) dir.create("figures")

# Event rate by exposure
p1 <- cohort %>%
  group_by(exposure) %>%
  summarise(event_rate = mean(event)) %>%
  ggplot(aes(x=factor(exposure), y=event_rate, fill=factor(exposure))) +
  geom_col() +
  labs(
    x = "Exposure (0=Unexposed, 1=Exposed)",
    y = "Event rate",
    fill = "Exposure"
  ) +
  theme_minimal()

ggsave("figures/event_rate_by_exposure.png", p1, width=6, height=4)

# Age distribution by exposure
p2 <- cohort %>%
  ggplot(aes(x=age, fill=factor(exposure))) +
  geom_histogram(position="dodge", bins=30, alpha=0.7) +
  labs(
    x="Age",
    y="Count",
    fill="Exposure"
  ) +
  theme_minimal()

ggsave("figures/age_distribution_by_exposure.png", p2, width=6, height=4)
