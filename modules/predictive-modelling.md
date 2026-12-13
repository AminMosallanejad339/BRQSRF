# Modality module: Predictive modelling and machine learning


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
This module is a methodological scaffold. Prediction, explanation, causal inference, and biological discovery are different objectives and should not be conflated.

## 1. Define intended use
Specify target population, prediction time, outcome, prediction horizon, intended decision/use, unit of prediction, and target generalization setting (new individuals, sites, batches, or time periods).

## 2. Prevent leakage
All preprocessing, feature selection, imputation, scaling, batch correction, and tuning must be performed within the training data of each resampling split when they learn from data. Split at the level that matches the target deployment unit; repeated samples from one person must not leak across train/test partitions if prediction is intended for new people.

## 3. Validation
Distinguish development, internal validation, temporal/geographic/site validation, and external validation. Use nested resampling when needed to separate tuning from performance estimation. Keep a final test set untouched until the analysis decisions are frozen.

## 4. Performance and uncertainty
Choose metrics appropriate to the task, class balance, calibration, and intended use. Report confidence intervals or uncertainty, calibration, discrimination, threshold selection, and subgroup performance where appropriate. Compare with meaningful baselines.

## 5. Interpretation and reporting
Document cohort flow, missingness, feature engineering, model specification, tuning, hyperparameters, validation design, performance, uncertainty, fairness/transportability considerations, and limitations.

For clinical prediction models, consult current TRIPOD+AI guidance and relevant extensions. TRIPOD+AI is a reporting guideline, not a quality appraisal tool or a substitute for methodological validation.
