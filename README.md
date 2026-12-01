# MLB-High-Leverage-wRC-Analysis
An MLB sabermetrics project investigating whether High Leverage wRC+ can predict hitters' next-season offensive performance. The project combines SQL, R, MATLAB, and Python for data management, statistical analysis, regression modeling, and machine learning.

# MLB High Leverage wRC+ Analysis

## Project Overview

This project investigates the relationship between hitters' High Leverage (HL) wRC+ performance and their overall offensive performance in the following MLB season.

The main objective is to determine whether performance under high-pressure situations provides useful predictive information about a hitter's next-season wRC+.

Using statistical analysis and machine learning techniques, the project evaluates the predictive value of High Leverage performance compared to overall offensive performance.

## Research Question

**Can High Leverage wRC+ predict a hitter's overall wRC+ in the following MLB season?**

The analysis focuses on:
- The relationship between High Leverage wRC+ and next-season overall wRC+.
- The predictive value of High Leverage performance.
- The comparison between different regression and machine learning models.
- The reliability and uncertainty of model estimates.

## Data Structure

The dataset is organized at the player-season level.

| Variable | Description |
|---|---|
| player_id | Unique player identifier |
| player_name | Player name |
| season | MLB season |
| hl_wrc_plus | High Leverage wRC+ |
| overall_wrc_plus | Overall season wRC+ |
| next_season_wrc_plus | Following season's overall wRC+ |

## Methodology & Technologies

### 1. SQL – Data Management
- Database creation and table design.
- Player and season-level data management.
- Data extraction and preparation for statistical analysis.

### 2. R – Statistical Analysis
- Data cleaning and preprocessing.
- Descriptive statistics.
- Correlation analysis.
- Linear regression.
- Statistical significance testing and regression diagnostics.

### 3. MATLAB – Statistical Modeling
- Regression modeling.
- Bootstrap resampling.
- Confidence interval estimation.
- Model comparison.

### 4. Python – Predictive Modeling
- Linear Regression.
- Random Forest Regressor.
- Gradient Boosting.
- Model evaluation using MAE, RMSE, and R².
- Feature importance analysis.

## Model Evaluation

The predictive models are evaluated using:

- **MAE:** Mean Absolute Error.
- **RMSE:** Root Mean Squared Error.
- **R²:** Coefficient of Determination.

A baseline model using current-season overall wRC+ is also included to evaluate whether High Leverage performance provides additional predictive value.

## Research Objective

The ultimate goal is to examine whether High Leverage offensive performance contains predictive information beyond conventional overall offensive statistics.

The findings will help evaluate the relationship between performance in high-pressure situations and subsequent offensive production.

## Tools & Libraries

- Microsoft SQL Server
- R / RStudio
- MATLAB
- Python
- Pandas
- NumPy
- Matplotlib
- Scikit-learn

## Project Status

In Progress
