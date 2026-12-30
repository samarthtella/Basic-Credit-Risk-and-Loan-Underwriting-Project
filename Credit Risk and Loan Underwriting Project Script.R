#Data set sourced from Kaggle, "Credit Risk Dataset" by "Lao Tse"
#https://www.kaggle.com/datasets/laotse/credit-risk-dataset/data

#Setting up needed packages!
library(tidyverse)
library(ggthemes)

#--Loading and Inspecting data--
#loading the datsset!
loan <- read.csv("credit_risk_dataset.csv")

#inspecting 
glimpse(loan)

summary(loan)
#we see a few outliers so we need to clean it.

#--Data Cleaning--
#making a clean version of the dataset

cleanloan <- loan %>%
  drop_na() %>% 
  filter(person_age < 95, person_emp_length < 60)

nrow(cleanloan)
nrow(loan)

#--Exploring, analyzing, and visualizing clean data--
loangradesum <- cleanloan %>% 
  summarize(
    total_loans = n(),
    default_rate = mean(loan_status),
    averageloanamt = mean(loan_amnt),
    averageintrate = mean(loan_int_rate)
  )

print(loangradesum)

#vizualizing 
loangradesum <- cleanloan %>% 
  group_by(loan_grade) %>% 
  summarize(
    total_loans = n(),
    default_rate = mean(loan_status)
  )

ggplot(loangradesum, aes(x= loan_grade, y = default_rate, fill = loan_grade)) +
  geom_col() +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Loan Default Rate",
    subtitle = "Historical default rate by bank assigned credit grade",
    x = "Loan Letter Grade (A,B,C,D,E,F,G)",
    y= "Default Rate(%)" ) +
  theme_economist() + theme(legend.position = "none")

#--Logistic Regression Model--
#we will use a Logistic Regression since "Default vs. Paid" are binary outcomes

riskmodel <- glm(
  loan_status ~ loan_percent_income +
    person_income +
    loan_int_rate +
    cb_person_default_on_file,
  data = cleanloan,
  family = "binomial"
)

summary(riskmodel)

## ^The results of that are kind of hard to read for an average joe, lets simplify it!

exp(coef(riskmodel))

#Our model shows that debt to income (loan_percent_income) and interest rate (loan_int_rate) are the biggest drivers of loan default

#--Simulating a policy being implemented based on Wells Fargo's "good" DTI
#Lets see what would happen of the bank introduced a new rule, where they reject any DTI(debt to income) ratio over 35% (Considered a "Good" ratio in the Wells Fargo DTI ratio)
#Figure of 35% obtained at wellsfargo.com/goals-credit/smarter-credit/credit-101/debt-to-income-ratio/understanding-dti/

#Baseline before policy:
baseline <- cleanloan %>% 
  summarize(
    total_loans = n(),
    totaldollarsdefaulted = sum(loan_amnt[loan_status == 1]), 
    overall_default_rate = mean(loan_status)
  )

print(baseline)

#Simulating turning away DTI borrowers higher than 35%
newpolicy<- cleanloan %>%
  mutate(loaneligibility = ifelse(loan_percent_income > 0.35, "Rejected (due to High DTI)", "Approved!")) %>%
  group_by(loaneligibility) %>%
  summarize( 
    loancount = n(),
    defaultrate = mean(loan_status),
    goodloanslost = sum(loan_status == 0),
    badloansprevented = sum(loan_status == 1),
    defaultdollarsimpact = sum(loan_amnt[loan_status == 1])
  )

print(newpolicy)
