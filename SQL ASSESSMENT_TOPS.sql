SQL ASSESSMENT:-

Section A: Concept Application

1. What is the functional difference between SELECT * and specifying column names, and when is each preferred?
ANS:-SELECT * selects all columns from a table, while specifying column names selects only the required columns. SELECT * is useful for quickly viewing all data, whereas specifying column names is preferred in practical queries because it is clearer and retrieves only the needed data.

2. Which keyword renames a column in the output, and does this alias change the actual table structure in the database?
ANS:-The AS keyword is used to rename a column in the query output. The alias only changes the name displayed in the result and does not change the actual column name or table structure in the database.

3. Why does wrapping a numeric value in quotes (e.g., '5000') in a WHERE clause create a data type conflict in SQL?
ANS:-When a numeric value such as 5000 is written as '5000', SQL treats it as a text/string value instead of a number. This can cause a data type conflict or require implicit conversion when compared with a numeric column. Numeric values should generally be written without quotes.

4. Contrast the results of ORDER BY Profit DESC versus ASC when the goal is to identify the top 10 most profitable orders.
ANS:-ORDER BY Profit DESC sorts profits from highest to lowest, while ORDER BY Profit ASC sorts them from lowest to highest. Therefore, DESC should be used when the goal is to identify the top 10 most profitable orders.

5. What is the T-SQL equivalent of the LIMIT clause in MS SQL Server, and why does syntax vary across SQL engines?
ANS:-The T-SQL equivalent of the LIMIT clause in MS SQL Server is TOP. For example, SELECT TOP 10 * FROM Orders returns the first 10 rows. SQL syntax varies across database engines because each database system has its own SQL dialect and implementation of certain features.

6. Explain the logical execution order of a query containing SELECT, WHERE, ORDER BY, LIMIT AND CLAUSES.
AMS:-The logical execution order of a query is generally FROM → WHERE → SELECT → ORDER BY → LIMIT/TOP. FROM identifies the table, WHERE filters the rows, SELECT chooses the columns, ORDER BY sorts the result, and LIMIT or TOP restricts the number of rows returned.



Section B: Practical Task 
1. Execute a query to retrieve the first 20 records from the orders table to verify data ingestion.
SELECT TOP 20 *
FROM orders;

2. Select Order ID, Order Date, Sales, and Profit, applying a column alias to display Sales as Total Sales.
SELECT Order_ID, Order_Date, Sales AS Total_Sales, Profit
FROM orders;

3. Filter the dataset to isolate all high-value transactions where the Sales figure exceeds 5000.
SELECT *
FROM orders
WHERE Sales > 5000;

4. Generate a report of the top 10 most profitable orders by sorting the records by Profit in descending order.
SELECT TOP 10 *
FROM orders
ORDER BY Profit DESC;


SECTION C RETAIL PROFITABILITY & MARKET SEGMENT ANALYSIS

 Database: Profitability
 Table: Order
 Tool: MySQL (XAMPP / phpMyAdmin)
 Dataset: Sample Superstore


-- Step 1: Verify first 20 records
SELECT *
FROM `Order`
LIMIT 20;

-- Step 2: High-value transactions
SELECT *
FROM `Order`
WHERE `COL 18` > 5000;

-- Step 3: Select required columns and apply alias
SELECT
    `COL 2` AS Order_ID,
    `COL 3` AS Order_Date,
    `COL 18` AS Total_Sales,
    `COL 21` AS Profit
FROM `Order`;

-- Step 4: Top 10 most profitable orders
SELECT
    `COL 2` AS Order_ID,
    `COL 18` AS Sales,
    `COL 21` AS Profit
FROM `Order`
ORDER BY `COL 21` DESC
LIMIT 10;

-- Step 5: Multi-condition filtering
SELECT *
FROM `Order`
WHERE `COL 18` > 1000
  AND `COL 20` > 0.20
  AND `COL 21` < 0;

-- Step 6: Region-wise performance report
SELECT
    `COL 13` AS Region,
    SUM(`COL 18`) AS Total_Sales,
    SUM(`COL 21`) AS Total_Profit,
    AVG(`COL 20`) AS Average_Discount
FROM `Order`
GROUP BY `COL 13`;

-- Step 7: Region performance sorted by profit
SELECT
    `COL 13` AS Region,
    SUM(`COL 18`) AS Total_Sales,
    SUM(`COL 21`) AS Total_Profit,
    AVG(`COL 20`) AS Average_Discount
FROM `Order`
GROUP BY `COL 13`
ORDER BY Total_Profit DESC;

-- Step 8: Loss-making transactions summary
SELECT
    `COL 2` AS Order_ID,
    `COL 13` AS Region,
    `COL 15` AS Category,
    `COL 18` AS Sales,
    `COL 20` AS Discount,
    `COL 21` AS Profit
FROM `Order`
WHERE `COL 21` < 0
ORDER BY `COL 21` ASC;

-- Step 9: Category-wise loss analysis
SELECT
    `COL 15` AS Category,
    COUNT(*) AS Loss_Making_Transactions,
    SUM(`COL 18`) AS Total_Sales,
    SUM(`COL 21`) AS Total_Loss
FROM `Order`
WHERE `COL 21` < 0
GROUP BY `COL 15`
ORDER BY Total_Loss ASC;

-- Step 10: Region-wise profit margin analysis
SELECT
    `COL 13` AS Region,
    SUM(`COL 18`) AS Total_Sales,
    SUM(`COL 21`) AS Total_Profit,
    AVG(`COL 20`) AS Average_Discount,
    (SUM(`COL 21`) / SUM(`COL 18`)) * 100 AS Profit_Margin
FROM `Order`
GROUP BY `COL 13`
ORDER BY Profit_Margin ASC;

-- Step 11: High discount and loss analysis
SELECT
    `COL 20` AS Discount,
    COUNT(*) AS Loss_Making_Orders,
    SUM(`COL 21`) AS Total_Loss
FROM `Order`
WHERE `COL 20` > 0.20
  AND `COL 21` < 0
GROUP BY `COL 20`
ORDER BY Total_Loss ASC;






 