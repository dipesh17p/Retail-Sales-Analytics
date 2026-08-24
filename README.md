# Retail Sales Analytics

## Project Overview

This project analyzes retail sales data to discover sales trends, identify top-performing products and categories, understand regional performance, and build a basic machine learning model to predict sales.

The project combines **Python, SQL, Power BI, and Machine Learning** to demonstrate a complete data analytics workflow.

---

## Objectives

* Clean and prepare retail sales data
* Perform exploratory data analysis (EDA)
* Identify important sales and business trends
* Analyze sales by category, region, product, and year
* Perform SQL-based business analysis
* Build an interactive Power BI dashboard
* Develop a Linear Regression model for sales prediction
* Evaluate the machine learning model using MAE, RMSE, and R²

---

## Technologies Used

* **Python**
* **Pandas**
* **NumPy**
* **Matplotlib**
* **Seaborn**
* **Scikit-learn**
* **Joblib**
* **SQL**
* **Power BI Desktop**
* **Jupyter Notebook**
* **Git & GitHub**

---

## Dataset

The project uses a retail sales dataset containing information about:

* Orders
* Customers
* Products
* Categories
* Regions
* Sales
* Profit
* Quantity
* Discount
* Shipping cost
* Shipping days
* Order dates
* Ship dates

The cleaned dataset is stored in the `data` folder.

---

## Project Structure

```text
Retail-Sales-Analytics/
│
├── data/
│   ├── superstore_sales_final.csv
│   ├── retail_sales_cleaned.csv
│   └── retail_sales_predictions.csv
│
├── models/
│   ├── retail_sales_linear_regression.pkl
│   └── other saved model files
│
├── notebook/
│   └── Retail_Sales_Analysis.ipynb
│
├── sql/
│   └── retail_sales_analysis.sql
│
├── powerbi/
│   └── Retail_Sales_Dashboard.pbix
│
└── README.md
```

---

## Data Cleaning and Preparation

The dataset was inspected and cleaned using Python and Pandas.

Major preparation steps included:

* Checking dataset structure and data types
* Handling missing values
* Converting date columns into appropriate formats
* Creating useful features such as `shipping_days`
* Creating year-related fields such as `order_year`
* Preparing categorical and numerical features for machine learning
* Removing rows with missing target values before model training

The final machine learning dataset contained approximately **48,660 usable records**.

---

## Exploratory Data Analysis

EDA was performed to understand the characteristics of the retail data.

The analysis included:

* Sales distribution
* Profit analysis
* Quantity analysis
* Discount analysis
* Sales by category
* Sales by region
* Sales trends over time
* Top-performing products
* Shipping performance

### Key Business Insights

* Sales showed a **consistent upward trend from 2011 to 2014**.
* Technology, Office Supplies, and Furniture were major product categories in terms of sales.
* Sales performance varied across regions.
* A small group of products generated substantially higher sales than many other products.
* Shipping time and other operational factors were included as potential predictors of sales.

---

## SQL Analysis

SQL was used to perform business-oriented analysis on the retail dataset.

Examples of SQL analysis include:

* Total sales
* Total profit
* Sales by category
* Sales by region
* Sales by year
* Top 10 products by sales
* Other grouped and aggregated business queries

The SQL queries are stored in:

```text
sql/retail_sales_analysis.sql
```

### Example Analysis

The Top 10 Products query groups products by name and calculates total sales:

```sql
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
```

---

## Power BI Dashboard

An interactive Power BI dashboard was created to present the main business findings.

### Dashboard Components

* **Total Sales**
* **Total Profit**
* **Total Quantity**
* **Average Discount**
* **Sales by Category**
* **Sales by Region**
* **Sales Trend by Year**
* **Top 10 Products by Sales**
* **Order Year Slicer**

The dashboard allows users to interactively filter the analysis by year.

---

## Machine Learning

A **Linear Regression** model was developed to predict sales.

### Features Used

Numerical features:

* `quantity`
* `discount`
* `shipping_cost`
* `shipping_days`
* `order_year`

Categorical features:

* `category`
* `segment`
* `region`

Categorical variables were transformed using **One-Hot Encoding**.

The data was divided into:

* **80% training data**
* **20% testing data**

A preprocessing and regression pipeline was used to ensure that data preparation and model training were performed consistently.

---

## Model Performance

The Linear Regression model achieved the following results:

| Metric | Result |
| ------ | -----: |
| MAE    |  70.33 |
| RMSE   | 114.71 |
| R²     |  0.671 |

### Interpretation

* **MAE = 70.33**: The model's predictions differ from actual sales by approximately 70 sales units on average.
* **RMSE = 114.71**: Larger prediction errors have a greater effect on this metric.
* **R² = 0.671**: The model explains approximately **67.1% of the variation in sales**.

For this basic Linear Regression implementation, the model provides a useful baseline for sales prediction.

---

## Saved Machine Learning Files

The trained model is saved as:

```text
models/retail_sales_linear_regression.pkl
```

The prediction results are saved as:

```text
data/retail_sales_predictions.csv
```

The prediction file contains:

* Actual Sales
* Predicted Sales

---

## Conclusion

This project demonstrates a complete retail sales analytics workflow, starting from raw data preparation and exploratory analysis and continuing through SQL analysis, interactive Power BI visualization, and machine learning.

The analysis provides useful insights into sales trends, product performance, regional performance, and other business factors. The Linear Regression model provides a baseline approach for predicting retail sales and achieved an R² score of approximately **0.67**.

Overall, the project demonstrates practical skills in:

**Data Cleaning → EDA → SQL → Power BI → Machine Learning → Business Insights**

---

## Future Improvements

Future versions of the project could include:

* Testing additional machine learning algorithms
* Hyperparameter tuning
* More advanced feature engineering
* Sales forecasting using time-series models
* Customer segmentation
* Profit prediction
* Deployment of the trained model as a web application
* Automated Power BI data refresh

---

## Author

**Dipesh joshi**

Retail Sales Analytics Project
