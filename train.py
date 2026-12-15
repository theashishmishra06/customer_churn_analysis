
"""Customer Churn Prediction Project"""

from pathlib import Path
import joblib
import numpy as np
import pandas as pd

from sklearn.compose import ColumnTransformer
from sklearn.ensemble import RandomForestClassifier
from sklearn.impute import SimpleImputer
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import (
    accuracy_score,
    precision_score,
    recall_score,
    f1_score,
    roc_auc_score,
    classification_report,
    confusion_matrix
)
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder, StandardScaler

BASE_DIR = Path(__file__).resolve().parent
DATA_PATH = BASE_DIR / "WA_Fn-UseC_-Telco-Customer-Churn.csv"

RANDOM_STATE = 42
TEST_SIZE = 0.20


def load_data():

    if not DATA_PATH.exists():
        raise FileNotFoundError(
            "Please upload the Telco Customer Churn CSV file."
        )

    df = pd.read_csv(DATA_PATH)

    df = df.drop_duplicates().copy()

    required = ["customerID", "Churn", "TotalCharges"]

    for col in required:
        if col not in df.columns:
            raise ValueError(f"Missing column: {col}")

    customer_ids = df["customerID"].copy()

    df["TotalCharges"] = pd.to_numeric(
        df["TotalCharges"], errors="coerce"
    )

    y = df["Churn"].astype(str).str.strip().map({
        "No": 0,
        "Yes": 1
    })

    if y.isna().any():
        raise ValueError("Invalid values found in Churn column.")

    X = df.drop(columns=["Churn", "customerID"])

    return X, y.astype(int), customer_ids


def create_preprocessor(X):

    numerical_features = X.select_dtypes(
        include=np.number
    ).columns.tolist()

    categorical_features = X.select_dtypes(
        exclude=np.number
    ).columns.tolist()

    numerical_pipeline = Pipeline([
        ("imputer", SimpleImputer(strategy="median")),
        ("scaler", StandardScaler())
    ])

    categorical_pipeline = Pipeline([
        ("imputer", SimpleImputer(strategy="most_frequent")),
        ("encoder", OneHotEncoder(handle_unknown="ignore"))
    ])

    preprocessor = ColumnTransformer([
        ("num", numerical_pipeline, numerical_features),
        ("cat", categorical_pipeline, categorical_features)
    ])

    return preprocessor


def main():

    X, y, customer_ids = load_data()

    X_train, X_test, y_train, y_test = train_test_split(
        X,
        y,
        test_size=TEST_SIZE,
        random_state=RANDOM_STATE,
        stratify=y
    )

    print("Dataset loaded successfully")
    print("Total records:", len(X))
    print("Training records:", len(X_train))
    print("Testing records:", len(X_test))

    models = {

        "Logistic Regression": LogisticRegression(
            max_iter=2000,
            class_weight="balanced",
            random_state=RANDOM_STATE
        ),

        "Random Forest": RandomForestClassifier(
            n_estimators=400,
            min_samples_leaf=2,
            class_weight="balanced",
            random_state=RANDOM_STATE,
            n_jobs=-1
        )
    }

    reports_dir = BASE_DIR / "reports"
    models_dir = BASE_DIR / "models"

    reports_dir.mkdir(exist_ok=True)
    models_dir.mkdir(exist_ok=True)

    results = []

    for name, estimator in models.items():

        print("\nTraining:", name)

        pipeline = Pipeline([
            ("preprocessor", create_preprocessor(X_train)),
            ("classifier", estimator)
        ])

        pipeline.fit(X_train, y_train)

        predictions = pipeline.predict(X_test)

        probabilities = pipeline.predict_proba(X_test)[:, 1]

        accuracy = accuracy_score(y_test, predictions)
        precision = precision_score(
            y_test, predictions, zero_division=0
        )
        recall = recall_score(
            y_test, predictions, zero_division=0
        )
        f1 = f1_score(
            y_test, predictions, zero_division=0
        )
        auc = roc_auc_score(y_test, probabilities)

        results.append({
            "Model": name,
            "Accuracy": accuracy,
            "Precision": precision,
            "Recall": recall,
            "F1 Score": f1,
            "ROC AUC": auc
        })

        print("\nClassification Report:")
        print(classification_report(
            y_test,
            predictions,
            target_names=["No Churn", "Churn"],
            zero_division=0
        ))

        print("Confusion Matrix:")
        print(confusion_matrix(y_test, predictions))

        safe_name = name.lower().replace(" ", "_")

        export = X_test.copy()

        export.insert(
            0,
            "customerID",
            customer_ids.loc[X_test.index].to_numpy()
        )

        export["actual_churn"] = y_test.to_numpy()
        export["predicted_churn"] = predictions
        export["churn_probability"] = probabilities

        export.to_csv(
            reports_dir / f"{safe_name}_predictions.csv",
            index=False
        )

        joblib.dump(
            pipeline,
            models_dir / f"{safe_name}_model.joblib"
        )

        pd.DataFrame(
            confusion_matrix(y_test, predictions),
            index=["Actual No Churn", "Actual Churn"],
            columns=["Predicted No Churn", "Predicted Churn"]
        ).to_csv(
            reports_dir / f"{safe_name}_confusion_matrix.csv"
        )

    comparison = pd.DataFrame(results)

    comparison.to_csv(
        reports_dir / "model_comparison.csv",
        index=False
    )

    print("\nFINAL MODEL COMPARISON")
    print(comparison.to_string(index=False))

    print("\nAll reports saved successfully!")
    print("Reports folder:", reports_dir)
    print("Models folder:", models_dir)


if __name__ == "__main__":
    main()



    
