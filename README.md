# customer-churn-prediction-ml-pipeline
# Customer Churn Prediction ML Pipeline

## Problem Statement
Retail businesses face significant revenue loss due to unnoticed customer churn. This project builds a machine learning pipeline that predicts customer churn on a weekly basis using transactional data.

The objective is to proactively identify at-risk customers and enable targeted retention strategies.

---

## System Architecture
SQL Feature Engineering → Python ML Pipeline → Random Forest Model → Churn Prediction

---

## Feature Engineering (SQL)
- Total Spend per time window
- Total Quantity purchased
- Purchase Frequency
- Temporal tumbling window features
- Churn indicator

---

## Machine Learning Pipeline
- Data preprocessing and scaling
- RandomForestClassifier with GridSearchCV
- Evaluation using Precision, Recall, F1-score
- Handling class imbalance

---

## Results
- Accuracy: 69%
- High precision for non-churn class
- Identified areas to improve churn recall

---

## Tech Stack
Python, SQL, Scikit-learn, Pandas

---

## Business Impact
Can be integrated into retail analytics systems to detect churn weekly and trigger retention actions.
