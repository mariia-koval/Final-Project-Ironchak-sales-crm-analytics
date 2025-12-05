Sales & CRM Analytics — Retail Dataset

Python · SQL · Tableau · Machine Learning

End-to-end analysis of one raw retail dataset containing customers, products, and transactions.


Project Objective
Build a complete Sales & CRM Intelligence System to understand revenue performance, 
customer behavior, satisfaction drivers, and operational efficiency


Scope & Pipeline
Python — data cleaning, feature engineering, EDA
SQL — relational database design (EER), querying, aggregation
Tableau — dashboarding: Sales, Customer Segmentation, Satisfaction, Operations, RFM & Cohorts
Statistics — hypothesis testing (t-test, ANOVA, chi-square)
Machine Learning — AOV prediction (Linear Regression,Random Forest, Gradient Boosting, XGBoost)

Dataset Size & Structure
301,000+ orders
86,753 customers
5 countries (USA, UK, Germany, Canada, Australia)
Full product, operations, ratings, feedback, shipping, payment, segments

Business Focus
Revenue optimization · Customer segmentation · Satisfaction analysis · 
Operational performance · Customer lifetime value (RFM) · Retention (Cohorts)

Tools & Technologies
Python (Pandas, NumPy, Matplotlib, Seaborn)
Data cleaning & wrangling
Feature engineering
Exploratory data analysis
RFM & Cohort calculations
Hypothesis testing
Machine Learning models

SQL (MySQL Workbench)
Relational database design (EER)
Data modeling: Customers, Orders, Products, Feedback
Aggregations, joins, KPIs
Exporting analytics tables for dashboards

Tableau
Interactive dashboards:
 Sales · Customer Segments · Satisfaction · Operations · RFM · Cohorts
KPI visualization
Executive insights

Scikit-Learn
ML pipelines
Linear Regression, Random Forest, Gradient Boosting, XGBoost
Performance evaluation (R², MAE, RMSE)

Other Tools
Jupyter Notebook
Excel/CSV 
Canva (presentation design)
GitHUB


Busines Questions

Sales
How does revenue evolve over time and across countries?
Which products and brands drive the most sales?

Customers
Who are our customers and how do segments differ in value?
Which groups generate the most revenue?

Satisfaction
What drives customer ratings?
Do shipping or payment methods impact satisfaction?

Operations
What is the performance of order statuses and shipping methods?

Retention & Loyalty
How do customer cohorts behave over time?
Which segments show the highest lifetime value?

Prediction
Can we forecast sales or AOV using customer and product features?

Hypothesis Testing
Gender vs AOV (t-test)
H0: There is no difference in AOV between male and female customers.
H1: AOV is significantly different between male and female customers.
Result: P-value: 0.6178059236506831. Accept H0.
No significant difference → male and female customers spend similarly.

Income Group vs Spending (ANOVA)
H0: Average monetary value is equal across income groups.
H1: At least one income group spends significantly more/less.
Result: P-value: 0.15050862663723727. Accept H0.
No significant difference → income is not a strong driver of spending.

Shipping Method vs Ratings (ANOVA)
H0: Mean rating is the same across all shipping methods.
H1: At least one shipping method has different average ratings.
Result: P-value: 1.2173728479864879e-27. Reject H0
Significant difference → Same-Day shipping yields best ratings.

Customer Segment × Order Status (Chi-Square)
H0: Order status is independent of customer segment.
H1: Order status depends on customer segment.
Result: P-value: 0.0. Reject H0.
Strong dependency → segment influences probability of processing/delivered.

Product Category vs Ratings (ANOVA)
H0: Mean rating is equal across categories.
H1: At least one category has significantly different ratings.
Result: P-value: 3.0834447454311826e-158. Reject H0.
Significant difference → Electronics highest, Clothing/Books lower.

RFM Segment vs Revenue (ANOVA)
H0: Revenue contribution is equal across RFM segments.
H1: At least one segment contributes more/less revenue.
Result: P-value: 0.0. Rejact H0.
Significant → Champions spend far more than other segments.

Models Trained

4 regression models:
Linear Regression
Random Forest Regressor
Gradient Boosting Regressor
XGBoost Regressor


Best Model → Random Forest
R² = 0.997
MAE ≈ 3.7 (Mean Absolute Error)
RMSE ≈ 63.6

ML Predictions

Segment-Level Revenue Predictions
Predicted order revenue patterns for segments:
Premium customers showed slightly higher predicted order values
Regular customers showed stable/consistent prediction
New customers lowest spend expectation

Country-Level Predictions
Forecasted revenue per order by country:
UK and USA showed strongest predicted order amount
Germany and Canada slightly lower

Next-Month Revenue Forecast
Model projected expected revenue per order for the upcoming month
 → around $1,278 per order (based on average predicted value). Last month $1368.05
-6.52 %

Business Recommendations
Improve Operational Efficiency
High share of pending/processing orders → optimize workflow & automation.
Invest in improving shipping reliability, especially for lower-performing methods.
Prioritize Standard & Same-Day logistics partners.

Enhance Customer Experience
Lower ratings in Clothing and Books → review quality, descriptions, or delivery expectation.
Promote Same-Day shipping, which significantly improves satisfaction.
Improve communication for delayed orders to reduce negative feedback.

Boost Revenue Through Targeted Segmentation
Focus retention campaigns on Champions and Potential Loyalists (highest CLV).
Develop activation flows for Hibernating and Lost segments.
Offer personalized promotions based on product category preferences.

Strengthen Market Strategy
UK and USA show highest predicted revenue → prioritize marketing spend there.
Tailor product recommendations by region (country-based preferences).
Expand high-performing product categories like Electronics and Grocery.

Invest in Retention Improvements
Early cohort drop-offs → redesign onboarding & follow-up journeys.
Offer incentives during Month 1 to stabilize retention curves.
Map churn signals from RFM + Cohorts to trigger automated CRM actions.

Conclusion

This project delivered a full end-to-end Sales & CRM analytics pipeline, including:

Data engineering (cleaning, wrangling, feature creation)
Relational SQL database (EER schema + analytical queries)
Exploratory analysis across sales, customers, satisfaction, and operations
Advanced CRM techniques (RFM segmentation & Cohort retention)
Statistical validation with hypothesis testing
Predictive modeling using multiple Machine Learning algorithms
Interactive Tableau dashboards for decision-making

Thank YOU!
contacts:
mariia.koval@sciencespo.fr
https://www.linkedin.com/in/mariia-v-koval/




