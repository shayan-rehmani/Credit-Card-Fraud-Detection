# Credit Card Fraud Detection & Risk Analytics

An end-to-end data analytics and machine learning project focused on identifying fraudulent credit card transactions, evaluating classification models, optimizing fraud detection thresholds, and translating analytical findings into actionable business insights through SQL Server and Power BI.

The project combines **Python, Machine Learning, SQL Server, and Power BI** to demonstrate how transaction data can be transformed into meaningful fraud detection and risk analytics.

---

## Project Overview

Credit card fraud is a major challenge for financial institutions and payment providers. Fraud detection systems must identify suspicious transactions while minimizing the number of legitimate transactions incorrectly flagged as fraudulent.

This project explores transaction-level data to:

- Understand transaction patterns and fraud distribution.
- Perform data cleaning and exploratory data analysis.
- Analyze fraud trends using SQL Server.
- Engineer features and prepare data for machine learning.
- Train and compare multiple classification algorithms.
- Evaluate model performance using fraud-focused metrics.
- Optimize classification thresholds to balance fraud detection and false alarms.
- Develop an interactive Power BI dashboard to communicate business insights.

The final solution provides both a technical evaluation of fraud detection models and a business-oriented view of transaction risk.

## Business Problem

Financial institutions need to detect fraudulent transactions accurately without unnecessarily blocking legitimate customers.

A fraud detection model must balance two important objectives:

1. **Detect fraudulent transactions:** Minimize fraud cases that go undetected.
2. **Reduce false alerts:** Avoid incorrectly classifying legitimate transactions as fraudulent.

Because fraudulent transactions represent a very small proportion of all transactions, accuracy alone is not a sufficient measure of model performance.

This project evaluates models using Precision, Recall, F1 Score, Average Precision (PR-AUC), and ROC-AUC, with additional threshold analysis to understand the trade-off between fraud detection and false positives.

## Dataset

**Source:** Credit Card Fraud Detection Dataset — ULB Machine Learning Group, available on Kaggle.

The original dataset contains European cardholder transactions collected over approximately two days.

| Dataset Attribute | Details |
|---|---|
| Original Transactions | 284,807 |
| Original Fraudulent Transactions | 492 |
| Original Legitimate Transactions | 284,315 |
| Features | 30 |
| Target Variable | Class |
| Fraud Label | 1 |
| Legitimate Label | 0 |

### Feature Description

| Feature | Description |
|---|---|
| Time | Seconds elapsed between each transaction and the first transaction |
| V1–V28 | Anonymized features generated through Principal Component Analysis (PCA) |
| Amount | Transaction amount |
| Class | Target variable indicating legitimate or fraudulent transactions |

**Important:** The original dataset does not provide identifiable customer or merchant information. The PCA-transformed variables are anonymized and cannot be interpreted as ordinary business attributes.

## Data Preparation

The dataset was examined for missing values, duplicate records, data types, class distribution, and general data quality.

Identical duplicate rows were removed during preprocessing.

| Data Preparation Metric | Result |
|---|---:|
| Original Records | 284,807 |
| Removed Duplicate Rows | 1,081 |
| Final Records | 283,726 |
| Final Fraudulent Transactions | 473 |
| Final Legitimate Transactions | 283,253 |
| Final Fraud Rate | 0.1667% |

Duplicate removal was based on identical rows because the dataset does not provide a unique transaction identifier. This is a documented preprocessing assumption.

### Class Imbalance

Fraudulent transactions represent approximately **0.1667%** of the cleaned dataset.

This severe class imbalance makes fraud detection challenging. A model could achieve high accuracy simply by predicting most transactions as legitimate, while failing to identify fraudulent activity.

To address this, the project uses class weighting and model-specific imbalance handling where appropriate.

## Technology Stack

| Category | Tools and Technologies |
|---|---|
| Programming Language | Python |
| Data Analysis | Pandas, NumPy |
| Data Visualization | Matplotlib, Seaborn |
| Machine Learning | Scikit-learn, XGBoost |
| Imbalanced Data Handling | Class Weights, Scale Positive Weight |
| Model Persistence | Joblib |
| Database | Microsoft SQL Server |
| Database Management | SQL Server Management Studio (SSMS) |
| Business Intelligence | Microsoft Power BI |
| Data Transformation | Power Query |
| Calculations | DAX |
| Development Environment | Google Colab, Jupyter Notebook |
| Version Control | Git and GitHub |

## Project Workflow

The project follows an end-to-end analytical workflow:

1. Dataset acquisition and data understanding.
2. Data cleaning and quality checks.
3. Exploratory Data Analysis (EDA).
4. SQL-based business analysis.
5. Feature engineering and preprocessing.
6. Machine learning model development.
7. Model evaluation and comparison.
8. Classification threshold optimization.
9. Power BI dashboard development.
10. Business interpretation and recommendations.

---

## Exploratory Data Analysis

EDA was performed to understand the structure and distribution of transactions and identify differences between fraudulent and legitimate transactions.

Key areas explored included:

- Distribution of fraudulent and legitimate transactions.
- Transaction amount distribution.
- Fraudulent transaction amounts.
- Fraud rate across transaction amount ranges.
- Transaction patterns across elapsed-time intervals.
- Distribution of anonymized PCA features.
- Differences in feature distributions between fraud and legitimate classes.

### Key Findings

- Fraudulent transactions account for only 0.1667% of the cleaned dataset.
- Fraudulent transactions have a higher average transaction amount than legitimate transactions.
- The highest observed fraud rate occurs in the zero-amount transaction category.
- The 501–1000 amount range also shows a comparatively elevated fraud rate.
- Certain anonymized PCA features show substantial differences between the two transaction classes.

These findings are exploratory associations and do not establish causation.

---

## SQL Server Analysis

The cleaned transaction dataset was imported into Microsoft SQL Server for structured business analysis.

**Database:** `CreditCardFraudDB`  
**Table:** `dbo.CreditCardTransactionsData`

The SQL analysis covers five major areas.

| SQL Analysis | Business Objective |
|---|---|
| Transaction Summary | Understand total transactions, fraud volume, and overall fraud rate |
| Transaction Amount Analysis | Compare transaction amount statistics across fraud classes |
| Fraud by Amount Range | Identify amount categories with comparatively higher fraud rates |
| Fraud by Time Interval | Examine fraud distribution across elapsed-time intervals |
| Fraud Feature Analysis | Compare selected anonymized PCA feature averages across transaction classes |

### Key SQL Findings

- Total cleaned transactions: 283,726.
- Fraudulent transactions: 473.
- Overall fraud rate: 0.1667%.
- Total amount associated with fraud-labelled transactions: 58,591.39.
- The zero-amount category has the highest observed fraud rate.
- The first four-hour elapsed-time interval has the highest observed fraud rate among the analyzed intervals.

The time intervals are based on elapsed seconds from the first transaction, not actual clock time.

### SQL Files

The SQL scripts are available in the `sql/` directory:

- `01_Transaction_Summary.sql`
- `02_Transaction_Amount_Analysis.sql`
- `03_Fraud_By_Amount_Range.sql`
- `04_Fraud_By_Time_Interval.sql`
- `05_Fraud_Feature_Analysis.sql`

---

## Feature Engineering and Preprocessing

Feature engineering was performed to prepare the transaction data for machine learning.

Key preprocessing steps included:

- Separating independent variables and the target variable.
- Removing redundant derived time-interval information from model predictors.
- Creating a log-transformed transaction amount feature.
- Splitting the dataset into training and testing subsets.
- Applying stratified sampling to preserve class proportions.
- Standardizing selected numerical features using StandardScaler.
- Fitting the scaler on training data to avoid preprocessing leakage into the test data.

The final model predictors include:

- Time
- V1–V28
- Amount
- Log_Amount

The target variable is `Class`.

The dataset was split using an 80:20 training-testing ratio with `random_state=42`.

---

## Machine Learning Models

Four classification algorithms were trained and evaluated.

| Model | Description |
|---|---|
| Logistic Regression | Baseline classification model |
| Decision Tree | Tree-based classification model |
| Random Forest | Ensemble learning model using multiple decision trees |
| XGBoost | Gradient boosting algorithm for classification |

Class imbalance was addressed using class weights for applicable models and `scale_pos_weight` for XGBoost.

### Model Evaluation Metrics

The models were evaluated using the following metrics:

**Precision:** Measures how many transactions predicted as fraudulent were actually fraudulent.

**Recall:** Measures how many actual fraudulent transactions were successfully detected.

**F1 Score:** Harmonic mean of Precision and Recall.

**Average Precision (PR-AUC):** Evaluates the precision-recall trade-off and is particularly useful for highly imbalanced classification problems.

**ROC-AUC:** Measures the model's ability to distinguish between the two classes across classification thresholds.

---

## Model Performance Comparison

The following results were obtained at the default classification threshold of 0.50.

| Model | Precision | Recall | F1 Score | PR-AUC | ROC-AUC |
|---|---:|---:|---:|---:|---:|
| Random Forest | 95.83% | 72.63% | 82.63% | 82.18% | 94.94% |
| XGBoost | 64.23% | 83.16% | 72.48% | 82.15% | 97.58% |
| Logistic Regression | 5.59% | 87.37% | 10.50% | 67.36% | 96.53% |
| Decision Tree | 13.92% | 80.00% | 23.71% | 49.64% | 90.74% |

### Model Selection

Random Forest achieved the highest F1 Score and Precision among the four evaluated models at the default 0.50 threshold.

XGBoost achieved the highest Recall and ROC-AUC.

This comparison highlights that the best model depends on the business objective:

- Higher Precision can reduce unnecessary fraud alerts.
- Higher Recall can help detect more fraudulent transactions.
- F1 Score provides a balance between Precision and Recall.
- PR-AUC helps evaluate model performance under severe class imbalance.

Random Forest was selected for further threshold analysis because it provided the strongest overall Precision-F1 balance in the default-threshold comparison.

---

## Threshold Optimization

A classification threshold determines the probability at which a transaction is classified as fraudulent.

The default threshold of 0.50 is not necessarily optimal for fraud detection.

Therefore, multiple thresholds were evaluated using the Random Forest model to understand how changing the decision boundary affects fraud detection.

### Threshold Comparison

| Threshold | Precision | Recall | F1 Score | True Positives | False Positives | False Negatives |
|---|---:|---:|---:|---:|---:|---:|
| 0.05 | 65.55% | 82.11% | 72.90% | 78 | 41 | 17 |
| 0.10 | 85.39% | 80.00% | 82.61% | 76 | 13 | 19 |
| 0.15 | 89.41% | 80.00% | 84.44% | 76 | 9 | 19 |
| 0.20 | 90.36% | 78.95% | 84.27% | 75 | 8 | 20 |
| 0.30 | 92.21% | 74.74% | 82.56% | 71 | 6 | 24 |
| 0.40 | 95.89% | 73.68% | 83.33% | 70 | 3 | 25 |
| 0.50 | 95.83% | 72.63% | 82.63% | 69 | 3 | 26 |
| 0.60 | 98.55% | 71.58% | 82.93% | 68 | 1 | 27 |
| 0.70 | 98.48% | 68.42% | 80.75% | 65 | 1 | 30 |
| 0.80 | 98.25% | 58.95% | 73.68% | 56 | 1 | 39 |
| 0.90 | 97.67% | 44.21% | 60.87% | 42 | 1 | 53 |

### Optimal Observed Threshold

The best observed F1 Score was achieved at a threshold of **0.15**.

| Metric | Result |
|---|---:|
| Selected Exploratory Threshold | 0.15 |
| Precision | 89.41% |
| Recall | 80.00% |
| F1 Score | 84.44% |
| True Positives | 76 |
| False Positives | 9 |
| False Negatives | 19 |
| True Negatives | 56,642 |

At the 0.50 threshold, the model detected 69 fraudulent transactions and generated 3 false positives.

At the 0.15 threshold, it detected 76 fraudulent transactions, with 9 false positives.

This demonstrates the trade-off between detecting more fraud and increasing the number of legitimate transactions flagged for investigation.

**Methodological note:** Threshold and model selection were explored using the test-set results in the current workflow. Therefore, the 0.15 threshold is an exploratory result, not an independently validated final operating threshold. A production-ready evaluation should select the threshold using validation data and evaluate it once on an untouched test set.

---

## Power BI Dashboard

An interactive Power BI report was developed to present the analytical findings and model evaluation results in a business-friendly format.

The report contains three pages.

### Page 1 — Fraud Overview

Provides a high-level view of the transaction dataset.

Key indicators include:

- Total Transactions
- Fraud Transactions
- Legitimate Transactions
- Fraud Rate
- Fraud Transaction Amount

Visualizations include transaction distribution and fraud rate across elapsed-time intervals.

### Page 2 — Transaction Risk Analysis

Explores transaction amounts and fraud patterns.

Visualizations include:

- Fraud Rate by Amount Range
- Fraud Transaction Count by Amount Range
- Transaction analysis across time intervals
- Interactive time-interval filtering

### Page 3 — Model Performance & Fraud Detection Analytics

Compares machine learning models and explores Random Forest threshold trade-offs.

Key components include:

- Model comparison using Precision, Recall, and F1 Score.
- Average Precision (PR-AUC) by model.
- ROC-AUC by model.
- Random Forest performance indicators.
- Threshold optimization analysis.
- Confusion matrix metrics at threshold 0.50.
- Fraud missed and legitimate transactions incorrectly flagged.

The dashboard combines model evaluation with business interpretation to make the results easier to understand.

### Dashboard Preview
## Power BI Dashboard

The complete interactive Power BI dashboard is available here:

📊 **[View / Download Credit Card Fraud Detection Dashboard (.pbix)](https://drive.google.com/file/d/1ONUBltCaZ-xEU7MqUVVegi6UGvvizpXY/view?usp=sharing)**

**Note:** Download the `.pbix` file and open it using Microsoft Power BI Desktop to explore the interactive reports.
#### 1. Fraud Overview
![Fraud Overview](screenshots/01_Fraud_Overview.png)

#### 2. Transaction Risk Analysis
![Transaction Risk Analysis](screenshots/02_Transaction_Risk.png)

#### 3. Model Performance & Fraud Detection Analytics
![Model Performance](screenshots/03_Model_Performance.png)

> Add the three Power BI page screenshots to the `screenshots/` folder using the filenames shown above for these previews to render on GitHub.

---

## Business Insights and Recommendations

Based on the analysis, the following insights and recommendations emerge.

### 1. Fraud Detection Requires More Than Accuracy

The dataset is highly imbalanced. Accuracy alone can hide poor fraud detection performance.

**Recommendation:** Prioritize Precision, Recall, F1 Score, and PR-AUC when evaluating fraud detection systems.

### 2. Threshold Selection Affects Fraud Detection

Reducing the classification threshold can identify more fraudulent transactions, but it also increases false positives.

**Recommendation:** Select an operating threshold based on the financial institution's tolerance for missed fraud, investigation costs, and customer friction.

### 3. Random Forest Provides a Strong Precision-F1 Balance

Random Forest achieved the strongest F1 Score and Precision at the default threshold among the evaluated models.

**Recommendation:** Retain Random Forest as the leading candidate for further validation, while considering XGBoost where higher Recall is a priority.

### 4. Transaction Amount Alone Is Not Sufficient

Some transaction amount ranges show higher fraud rates, but fraud can occur across different transaction values.

**Recommendation:** Combine transaction amount with additional transaction patterns and model predictions rather than relying on a single feature.

### 5. Fraud Monitoring Should Balance Risk and Customer Experience

False positives can create unnecessary investigation work and inconvenience legitimate customers.

**Recommendation:** Use threshold optimization and ongoing model monitoring to balance fraud prevention with customer experience.

---

## Project Structure

```text
Credit-Card-Fraud-Detection/
│
├── dashboards/
│   └── Credit Card Fraud Detection and Risk Analytics.pbix
│
├── screenshots/
│   ├── 01_Fraud_Overview.png
│   ├── 02_Transaction_Risk.png
│   └── 03_Model_Performance.png
│
├── models/
│   ├── decision_tree.joblib
│   ├── logistic_regression.joblib
│   ├── random_forest.joblib
│   ├── xgboost.joblib
│   ├── standard_scaler.joblib
│   └── model_comparison.csv
│
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Exploratory_Data_Analysis.ipynb
│   ├── 03_Feature_Engineering.ipynb
│   ├── 04_Model_Training.ipynb
│   └── 05_Model_Evaluation.ipynb
│
├── reports/
│   ├── illustrative_amount_scenario.csv
│   ├── model_comparison_default_threshold.csv
│   └── threshold_analysis.csv
│
├── sql/
│   ├── 01_Transaction_Summary.sql
│   ├── 02_Transaction_Amount_Analysis.sql
│   ├── 03_Fraud_By_Amount_Range.sql
│   ├── 04_Fraud_By_Time_Interval.sql
│   └── 05_Fraud_Feature_Analysis.sql
│
│
├── .gitignore
├── README.md
└── requirements.txt
```

Model files are generated artifacts. They can be recreated by running the training notebook. The original dataset is not included in the repository.

---

## How to Reproduce the Project

### Prerequisites

Install the following:

- Python 3.10 or later
- Jupyter Notebook or Google Colab
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI Desktop
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/shayan-rehmani/Credit-Card-Fraud-Detection.git
cd Credit-Card-Fraud-Detection
```

### 2. Create a Virtual Environment

```bash
python -m venv venv
```

Activate it on Windows:

```bash
venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Download the Dataset

Download the Credit Card Fraud Detection dataset from Kaggle.

Place the extracted `creditcard.csv` file in the `data/` directory.

The dataset is not included in this repository because it is externally sourced.

### 5. Run the Notebooks

Run the notebooks in the following order:

1. `01_Data_Understanding.ipynb`
2. `02_Exploratory_Data_Analysis.ipynb`
3. `03_Feature_Engineering.ipynb`
4. `04_Model_Training.ipynb`
5. `05_Model_Evaluation.ipynb`

Follow the notebook instructions for data paths and generated artifacts.

### 6. Run SQL Analysis

Create a SQL Server database named:

```sql
CreditCardFraudDB
```

Import the cleaned transaction dataset into:

```sql
dbo.CreditCardTransactionsData
```

Execute the SQL scripts in the `sql/` directory using SSMS.

### 7. Open the Power BI Dashboard

Open the `.pbix` file from the `dashboards/` directory.

If prompted, update the SQL Server connection to match your local SQL Server instance and refresh the data.

---

## Limitations

This project is based on a publicly available, anonymized dataset and has several limitations.

1. The dataset represents approximately two days of transactions, so it does not support reliable long-term seasonal or annual fraud trend analysis.
2. The PCA features V1–V28 are anonymized and do not have direct business interpretations.
3. Customer and merchant identifiers are not available, so customer-level and merchant-level fraud profiling is outside the scope of this project.
4. Duplicate records were removed based on identical rows because no unique transaction identifier was available.
5. The sum of fraudulent transaction amounts represents the value associated with fraud-labelled records. It should not be interpreted as confirmed financial losses, recovered amounts, or realized savings.
6. The threshold optimization results are exploratory because threshold selection was performed using test-set results.
7. The model has not been deployed into a live payment processing environment.

These limitations should be considered when interpreting the results and applying the findings to real-world fraud detection systems.

---

## Future Improvements

Potential future enhancements include:

- Perform validation-based threshold optimization and final independent testing.
- Apply cross-validation for more robust model comparison.
- Evaluate additional anomaly detection techniques.
- Explore explainable AI methods such as SHAP.
- Develop a real-time fraud prediction API.
- Build a transaction monitoring application.
- Incorporate investigation costs and false-decline costs into threshold selection.
- Monitor model performance and data drift over time.

---

## Conclusion

This project demonstrates an end-to-end approach to credit card fraud detection and risk analytics using Python, SQL Server, machine learning, and Power BI.

It covers the complete analytical workflow, from understanding and preparing transaction data to building predictive models, evaluating their performance, optimizing classification thresholds, and presenting findings through an interactive dashboard.

Beyond model accuracy, the project highlights the importance of balancing fraud detection, false positives, and operational decision-making.

**The overall objective is to turn transaction data into meaningful insights that support better fraud detection and risk management decisions.**

---

## Author

**Mohd Shayan Rehmani**

Data Analytics | Python | SQL | Power BI | Machine Learning

GitHub: `shayan-rehmani`

---

*Disclaimer: This project is developed for educational and portfolio purposes. The model outputs and business recommendations are based on a publicly available dataset and should not be treated as a production-ready financial fraud detection system.*