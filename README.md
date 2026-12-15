
# Customer Churn Prediction and Analysis

## Project Overview

This project focuses on analyzing customer churn behavior using the IBM Telco Customer Churn dataset.

Machine Learning techniques are used to predict whether a customer is likely to leave the company.

Two classification algorithms are implemented and compared:

- Logistic Regression
- Random Forest Classifier

The main objective is to identify customers at risk of leaving and help businesses understand customer retention patterns.

## Dataset Information

Dataset: IBM Telco Customer Churn

- Total Records: 7,043
- Total Features: 21
- Target Variable: Churn
- Churned Customers: 1,869
- Non-Churned Customers: 5,174

## Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- SQL
- Jupyter Notebook

## Project Workflow

### 1. Data Loading
Loaded the Telco Customer Churn dataset using Pandas.

### 2. Exploratory Data Analysis
Analyzed customer characteristics and churn distribution.

### 3. Data Cleaning
- Removed duplicate records.
- Handled missing values.
- Converted TotalCharges into numeric format.
- Encoded the target variable.

### 4. Feature Engineering and Preprocessing
- Separated numerical and categorical features.
- Applied StandardScaler.
- Applied OneHotEncoder.
- Excluded customerID from model training.

### 5. Model Training

Implemented two Machine Learning models:

- Logistic Regression
- Random Forest

### 6. Model Evaluation

Models are evaluated using:

- Accuracy
- Precision
- Recall
- F1 Score
- ROC-AUC
- Confusion Matrix
- ROC Curve

## Model Performance

The recorded experimental results are:

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 0.74 | 0.78 |
| Precision | 0.50 | 0.58 |
| Recall | 0.78 | 0.64 |
| F1 Score | 0.61 | 0.61 |
| ROC-AUC | 0.84 | 0.83 |

Note: Results may vary depending on preprocessing and library versions.

## Key Findings

- Month-to-month contract customers show higher churn.
- Long-term contract customers show lower churn.
- Customer tenure is an important factor to investigate.
- Logistic Regression achieves higher churn recall.
- Random Forest achieves higher churn precision.

## Project Structure

```text
customer_churn_analysis/
│
├── WA_Fn-UseC_-Telco-Customer-Churn.csv
├── customer_churn_analysis.ipynb
├── train.py
├── customer_analysis.sql
├── README.md
├── .gitignore
│
├── reports/
└── models/
```

## How to Run the Project

### Step 1: Clone Repository

```bash
git clone https://github.com/theashishmishra06/customer_churn_analysis.git
```

### Step 2: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 3: Run the Project

```bash
python train.py
```

Alternatively, open the Jupyter Notebook and execute all cells.

## Expected Outputs

- Model comparison report
- Customer churn predictions
- Confusion matrices
- Classification reports
- Trained Machine Learning models

## Conclusion

This project demonstrates how Machine Learning can be applied to customer churn prediction.

The comparison between Logistic Regression and Random Forest highlights the importance of evaluating multiple performance metrics rather than relying only on accuracy.

The predictions can support customer retention analysis, but actual retention improvements require business validation.

## Future Scope

- Experiment with gradient boosting algorithms such as XGBoost and LightGBM to further improve recall on churned customers.
- Apply hyperparameter tuning (GridSearchCV / RandomizedSearchCV) and handle class imbalance using techniques like SMOTE.
- Deploy the best-performing model as an interactive web app using Streamlit or Flask for real-time churn prediction.

## Author

Ashish Mishra

GitHub: https://github.com/theashishmishra06

