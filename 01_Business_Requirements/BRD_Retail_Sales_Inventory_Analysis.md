# Business Requirements Document (BRD)cd "C:\Users\VIBHAV\Downloads\retail-sales-inventory-analysis\retail-sales-inventory-analysis"

## 1. Project Information

**Project Name:** Retail Sales & Inventory Analysis  
**Document Type:** Business Requirements Document  
**Version:** 1.0  
**Project Type:** Simulated Business Case Study  
**Prepared By:** Vibhav Joshi  
**Tools:** Excel, SQL, Power BI, DAX, Power Query

## 2. Business Background

The retail company receives sales transactions across multiple regions, product categories, customer segments, and shipping methods. Management requires a consolidated view of sales trends, profitability, and product demand.

A Regional Sales Manager has requested an investigation into a suspected Q3 sales decline in a selected region.

## 3. Business Problem Statement

Management needs to identify the factors contributing to changes in regional sales performance, including product category performance, customer segment behavior, profitability, discounting, and product demand.

## 4. Business Objectives

- Analyze sales and profit trends over time.
- Compare regional performance across quarters.
- Identify underperforming products and categories.
- Understand customer segment contribution.
- Analyze the relationship between discounts and profitability.
- Identify high-demand products that may require inventory monitoring.
- Develop an interactive dashboard.
- Provide data-supported findings and suggested actions.

## 5. Stakeholders

**Primary:** Regional Sales Manager

**Secondary:** Sales Operations, Inventory Planning, Business Management

## 6. Simulated Stakeholder Request

“Our Q3 sales appear to be declining in the selected region. Please investigate the trend, identify the products and customer segments contributing to the change, and determine whether profitability or discounting may be influencing the results.”

## 7. Scope

### In Scope

- Sales trend analysis
- Regional and state-level analysis
- Category and sub-category analysis
- Customer segment analysis
- Profit and profit margin analysis
- Discount analysis
- Quantity sold and product demand analysis
- Data cleaning
- SQL analysis
- Power BI dashboard
- Business insights report

### Out of Scope

- Real-time inventory tracking
- Warehouse stock reconciliation
- Supplier management
- Purchase order processing
- Live forecasting
- ERP integration

## 8. Business Questions

1. What is the overall sales and profit trend?
2. How does the selected region compare with other regions?
3. Is Q3 lower than the comparison period?
4. Which states contribute most to the change?
5. Which categories and sub-categories are affected?
6. Which customer segments are affected?
7. Are discounts associated with lower profit margins?
8. Which products have high sales but low profit?
9. Which products have high quantity sold?
10. What actions should management investigate?

## 9. KPIs

- Total Sales
- Total Profit
- Total Orders
- Total Quantity
- Average Order Value
- Profit Margin
- Sales Growth %
- Profit Growth %
- Sales by Region
- Sales by Category
- Sales by Segment
- Average Discount

## 10. Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | Dashboard shall display sales, profit, orders, and quantity. |
| FR-02 | Users shall filter by year, quarter, region, category, and segment. |
| FR-03 | Dashboard shall display monthly and quarterly sales trends. |
| FR-04 | Dashboard shall compare regional performance. |
| FR-05 | Dashboard shall identify underperforming categories and sub-categories. |
| FR-06 | Dashboard shall display profit margin by category. |
| FR-07 | Dashboard shall support discount and profitability analysis. |
| FR-08 | Dashboard shall identify high-demand products using quantity sold. |
| FR-09 | Dashboard shall support drill-down by region, state, and product. |
| FR-10 | Cleaning and analysis steps shall be documented. |

## 11. Non-Functional Requirements

- Dashboard should be easy to understand.
- KPI definitions must be documented.
- Data transformations must be reproducible.
- Visual formatting should be consistent.
- Findings must be supported by data.
- Report should respond efficiently to filters.

## 12. Data Requirements

### Sales
Order ID, Order Date, Sales, Quantity, Profit, Discount

### Product
Category, Sub-Category, Product Name

### Customer
Customer ID, Customer Name, Segment

### Geography
Region, State, City

### Shipping
Ship Date, Ship Mode

## 13. Assumptions

- Dataset is public and used for educational purposes.
- Business problem is simulated.
- Q3 is defined using calendar quarters.
- Actual inventory stock levels are not included in the base dataset.
- Findings depend on the dataset period and quality.

## 14. Deliverables

1. Cleaned dataset
2. Cleaning documentation
3. SQL queries
4. BRD
5. Power BI dashboard
6. Dashboard screenshots
7. Business insights report
8. GitHub repository

## 15. Success Criteria

- KPIs are accurate and defined.
- Users can investigate regional performance.
- SQL queries are reproducible.
- Findings are clearly documented.
- Repository is understandable to a recruiter or stakeholder.

## 16. Risks and Limitations

- Dataset may not include actual inventory data.
- Stakeholder requirement is simulated.
- Historical association does not prove causation.
- Results depend on the selected comparison period.

## 17. Approval

**Prepared By:** Vibhav Joshi  
**Project Status:** Portfolio Case Study  
**Approval Status:** Simulated Business Requirement
