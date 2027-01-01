# Basic-Credit-Risk-and-Loan-Underwriting-Project
This is a practice data science project created to develop and demonstrate hands on skills in RStudio (tidyverse, ggplot2), statistical modeling, and financial risk analysis using the public "Credit Risk Dataset" from Kaggle.

The Business Problem:
Lots of consumer lenders have to balance the constant trade off between loan volume growing and being able to minimize credit losses. Using a cleaned dataset of 28,632 historical consumer loans from Kaggle, this project serves to identify the primary factors of loan defaulting and simulates a policy to show the impact of enforcing a stricter loan to income cutoff.

Key Findings:
1. Risk Concentration by Bank Assigned Letter Grade: Loan default rates climb heavily up across individuals with lower bank assigned credit tiers (Grades D,E,F,G), confirming the risk hierarchy with the letter grades (higher grades less likely to default, lower grades more likely to default)
2. Primary Factors Leading to a Default: Using a logistic regression model, we can see that loan to income ratio (loan_percent_income) and Interest Rate (loan_int_rate) are the strongest predictors on if a loan will be defaulted. It is shown that every 1 percent that interest rates rise, the odds of default raise by 34.6%.
3. Underwriting Policy Potential Impact (Capping loan to income at 35%): I tested a 35% loan-to-income cap. The number was borrowed from Wells Fargo's DTI guidance as a starting point only, since DTI measures total debt payments and this ratio does not. Adopting the Wells Fargo benchmark for manageable debt/good DTI (which is 35% or less) and rejecting loan applications above a 35% loan to income yields a significant reduction in risk. We see that it avoids $22,044,100 in defaulted principal (a 32.3% reduction in total default losses), lowers the overall default rate from 21.7% to 18.1%, and actually retains 97.7% of good borrowers, only turning away just 6.6% (1,884) of total applicants (a segment that defaulted at a 72.5% rate).

Simulation Summary image attached in Repository

Visualization attached in Repository

Limitations and Next Steps:
1. Omitted Data and Confounding Variables: This dataset is missing key factors that contribute to actual underwriting practices. Factors such as Credit Score based on the FICO or VantageScore models, external debt obligations, and other economic factors. loan_int_rate acts partially as a confounding variable, as banks routinely put on higher interest rates onto loans they perceive as risky.
2. The next steps would include testing machine learning classifiers and models to compare predictive accuracy against the baseline logistic regression and modeling net interest margin tradeoffs across multiple loan to income cutoffs (e.g., 30% vs. 35% vs. 40%).
3. The dataset does not include total borrower debt, so true loan to income cannot be calculated. This analysis uses loan-to-income (loan_percent_income), which covers only the new loan. It likely understates each borrower's total debt burden, so the 35% cap stated should not be read as a DTI guideline.

Tools and Methods Used:
1. Languages: R
2. Libraries: tidyverse, ggthemes
3. Techniques: Data cleaning & outlier removal, exploratory group aggregation, ggplot2 visualization, binomial logistic regression (glm), and underwriting policy simulation
4. Data and Benchmark Sources
- Credit Risk Dataset by Lao Tse (Kaggle) https://www.kaggle.com/datasets/laotse/credit-risk-dataset
- What is a Good Debt-to-Income Ratio? (Wells Fargo) https://www.wellsfargo.com/goals-credit/smarter-credit/credit-101/debt-to-income-ratio/understanding-dti/


THANK YOU FOR READING IF YOU MADE IT THIS FAR! Please let me know any improvements or comments or even suggestions as i am always striving to get better :D
