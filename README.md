# E-Commerce Sales Analysis

## Project Overview

This project focuses on analyzing e-commerce sales data to identify sales trends, understand customer purchasing patterns, and evaluate business performance across different categories, regions, products, and sales channels.

The analysis uses Python, Pandas, SQL, and data visualization to clean, explore, and interpret the dataset.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- SQLite
- SQL
- JupyterLab

## Dataset

The dataset contains e-commerce transaction records with information such as:

- Order ID
- Order Date
- Region
- Category
- Product
- Quantity
- Unit Price
- Discount
- Sales Channel

## Project Workflow

### 1. Data Understanding
- Inspected dataset structure and dimensions.
- Examined data types and statistical summaries.
- Identified missing values, duplicates, and unusual records.

### 2. Data Cleaning
- Converted order dates into datetime format.
- Removed duplicate records.
- Handled missing values.
- Investigated zero-quantity records.
- Created new columns for Gross Sales and Net Sales.

### 3. Exploratory Data Analysis (EDA)

Analyzed business performance across:

- Category-wise sales and quantity.
- Region-wise sales performance.
- Sales channel performance.
- Product-level revenue.
- Monthly sales trends.
- Average Order Value (AOV).
- Revenue per unit.

### 4. SQL Analysis

Used SQLite to perform business-oriented queries, including:

- Sales by category and region.
- Order counts and average order value.
- Sales channel comparisons.
- Product-level analysis.
- Monthly performance analysis.
- Revenue per unit calculations.

### 5. Data Visualization

Created visualizations using Matplotlib to understand:

- Monthly revenue trends.
- Category-wise sales.
- Category-wise quantity.
- Regional revenue.
- Sales channel performance.
- Product revenue.

## Key Findings

- Electronics generated the highest net sales among all categories.
- Clothing recorded the highest quantity sold.
- East was the highest-performing region by net sales.
- Website was the leading sales channel.
- Mouse generated the highest product-level revenue.
- January recorded the highest monthly revenue.
- May was identified as one of the weakest months in terms of sales performance.

## Project Files

| File | Description |
|---|---|
| `ecommerce_analysis.ipynb` | Complete Python analysis and SQL execution |
| `sales_analysis.sql` | Standalone SQL queries |
| `ecommerce_sales_analysis.csv` | Original dataset |
| `ecommerce_sales_cleaned.csv` | Cleaned dataset |
| `requirements.txt` | Required Python libraries |

## How to Run

1. Clone or download this repository.
2. Install the required dependencies:

   `pip install -r requirements.txt`

3. Open the Jupyter Notebook:

   `jupyter lab`

4. Open `ecommerce_analysis.ipynb`.
5. Run the notebook cells sequentially to perform data cleaning, analysis, visualization, and SQLite database creation.

**Note:** The standalone SQL file assumes the SQLite `sales` table has already been created by running the notebook.

## Learning Outcomes

Through this project, I gained practical experience in:

- Data cleaning and preprocessing.
- Exploratory Data Analysis.
- Data aggregation and grouping using Pandas.
- SQL queries and business analysis.
- Data visualization.
- Interpreting data to identify business insights.

---

**Project Type:** Data Analytics

**Status:** Analysis completed; dashboard and further presentation improvements pending.