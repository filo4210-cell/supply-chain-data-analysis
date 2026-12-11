# supply-chain-data-analysis
End-to-end Supply Chain Data Analysis project using SQL Server and Power BI. Focused on data cleaning, exploratory data analysis, inventory management, sales performance, demand patterns, and supply chain optimization. Includes interactive dashboards and data-driven business recommendations.

# 🚚 Supply Chain Data Analysis: SQL Server & Power BI

End-to-end supply chain data analysis project using SQL Server and Power BI. Focused on data cleaning, exploratory data analysis, inventory management, sales performance, demand patterns, and supply chain optimization. Includes interactive dashboards and data-driven business recommendations.

## 🛠️ Tools & Technologies Used
1. MS SQL Server / SSMS
2. MS Power BI
3. DAX
4. MS Excel (for processing data in CSV format)
5. Jamovi (only for correlation)
6. GitHub

## 🎯 Business Questions
1. Which products drive most of the revenue, and where should inventory management focus? – ABC analysis, cumulative analysis
2. How effective are promotions? How much do KPIs change for products with/without promotions? – Promotion analysis
3. How are revenue and order volume developing over time? – Power BI "Revenue & Order Volume" page
4. Which suppliers have the longest/shortest delivery time? – Power BI "Supplier Insights" page
5. What business recommendations can be made from this dataset?

## 📌 Project Workflow
1. Creation of the database and DDL commands for the staging table in SQL
2. Migration of the dataset (CSV format) to the database using BULK INSERT
3. Identifying data quality issues
4. Data cleaning, such as handling NULL values, blank spaces, inconsistent spelling, negative values, invalid values, duplicate rows, and more
5. Creating a clean staging supply chain table where all the cleaned data is stored
6. Creating fact and dimension tables, along with a structured data schema. The purpose is just to showcase my ability to work with basic data modeling and my understanding of the principles of relational databases, constraints, and keys. This step is not obligatory; the whole analysis could be done without it.
7. Data analysis in SQL – partially; EDA was done alongside the data cleaning (min/max values, outliers), ABC analysis, cumulative analysis, and promotion analysis
8. Data migration to Power BI
9. DAX calculations – KPIs
10. Data visualization pages – Power BI
11. Business insights & recommendations – Word doc

## 📊 Dataset Overview
The dataset has over 91,000 records with the following columns:
Date, SKU_ID, Warehouse_ID, Supplier_ID, Region, Units_Sold, Inventory_Level, Inventory_Level_Category, Supplier_Lead_Time_Days, Reorder_Point, Order_Quantity, Unit_Cost, Unit_Price, Promotion_Flag, Stockout_Flag, Demand_Forecast

## 💡 Business Recommendations
1. **Plan inventory for seasonal demand** – Be aware of the seasonality of orders, which peak in February and early March in particular (units sold in Feb. compared to Jan. up by ~11.6%; in March compared to Feb. up by ~17%).
2. **Manage supplier lead-time risk** – The longest average delivery time comes from Supplier 4, at ~8.5 days. At this point it may not be a problem, since the supplier with the shortest lead time takes ~6.5 days on average, a gap of only about 2 days. However, lead times may change in the future, so if they keep getting longer, it is worth considering negotiations with the supplier or backup suppliers.
3. **Use promotions more strategically** – Promotion effectiveness:
   - Average revenue without promotion: 355.96
   - Average revenue with promotion: 456.58
   - Average units sold without promotion: 19 units
   - Average units sold with promotion: 24 units

   Promotions led to a ~21% change in units sold and a ~23% change in revenue. The company should consider continuing promotional activities. Promotions are spread evenly across the year (~10% of days each month), regardless of demand. Recommendation: concentrate promotions in February through June, when the same percentage lift adds the most units, and check stock levels before each campaign.


 Author
 -------------------------------------------
 Kucharovič Filip
email:f.kucharovic@outlook.sk
LinkedIN:www.linkedin.com/in/filip-kucharovič-3788b9308
