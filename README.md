# supply-chain-data-analysis
End-to-end Supply Chain Data Analysis project using SQL Server and Power BI. Focused on data cleaning, exploratory data analysis, inventory management, sales performance, demand patterns, and supply chain optimization. Includes interactive dashboards and data-driven business recommendations.

🚚 Supply Chain Data Analysis: SQL Server & Power BI
------------------------------------------------
End-to-end Supply Chain Data Analysis project using SQL Server and Power BI. Focused on data cleaning, exploratory data analysis, inventory management, sales performance, demand patterns, and supply chain optimization. Includes interactive dashboards and data-driven business recommendations.

🛠️ Tools & Technologies Used
---------------------------------------------
1.MS SQL Server / SSMS
2.MS Power BI
3.DAX
4.MS Excel (for processing data in csv format)
5.Jamovi (only for correlation)
6.Github

🎯 Business Questions
---------------------------------------------
Which products drive most of the revenue, and where should inventory management focus?- ABC analysis, cumulative analysis
How effective are promotions? How much do KPI's change in products with / without a promotions? - Promotion analysis
How are revenue and order volume developing over time? -Power BI "Revenue & Order Volume" page
Which suppliers have the longest/ shortest time to deliver a product?  Power BI "Supplier insights" page
What business recommendation can be made from this dataset?

📌Project Workflow
----------------------------------------------

1. Creation of database and DDL commands for the staging table in sql
2. Migration of dataset (csv format) to database, by BULK INSERT
3. Figuring out data quality issues
4. Data cleaning such as handling NULL values, blank spaces, incosistent spelling, negative values, invalid values ,duplicate rows and more...
5. Creating staging supply chain clean table where all the cleaned data is stored
6. Creating fact and dimensional tables, along with a structured data schema. The purpose is just to showcase my ability to work with basic data modeling and understanding principles of relational databases , constraints , keys. This step is not obligatory, the whole analysis could be done without it
7. Data analysis in SQL- partialy, EDA was done alongside the datacleaning , ( min, max values, outliers), ABC analysis, Cumulative analysis, Promotion analysis 
8. Data migration to Power BI
9. DAX calculations - KPI's 
10. Pages of Data Visualization – Power BI
11. Business Insights & Recommendations - Word doc.

📊 Dataset Overview
--------------------------------------------
Dataset has over 91000 + records, with following columns:
Date
SKU_ID
Warehouse_ID
Supplier_ID
Region
Units_Sold
Inventory_Level
Inventory_Level_Category
Supplier_Lead_Time_Days
Reorder_Point
Order_Quantity
Unit_Cost
Unit_Price
Promotion_Flag
Stockout_Flag
Demand_Forecast

💡 Business Recommendations
------------------------------------------------
1. Plan inventory for seasonal demand
-Awareness of seasonality of orders that peak in early  March and February especially, (Units sold in Feb. compared to Jan up by  ∼ 11,6%, in March compared to Feb. up by  ∼ 17%,) 
2. Manage supplier lead-time risk
-Average longest days to deliver a product is from Supplier 4, ∼ 8,5 days .At this point it may not be a problem , since supplier with shortest lead time days takes on average ∼ 6.5 days,  which is a gap around only 2 days , but in the future, lead time days may change, so if it keeps on getting longer, it’s worth considering a negotiations with supplier, or a backup suppliers.
3. Use promotions more strategically
-Promotion effectiveness :  Average revenue without promotion: 355,96
           Average revenue with promotion:456,58
           Average units sold with promotion:19 units
           Average units sold with promotion:24 units
∼21 % change in units sold and ∼23 % change in revenue due to promotions. The company should consider continuing promotional activities. 
Promotions are spread evenly across the year (~10 % of days each month), regardless of demand.
Recommendation: concentrate promotions   in February through June, when the same % lift adds the most units, and check stock levels before each campaign. 

 Author
 -------------------------------------------
 Kucharovič Filip

