-- Sales by Geography
SELECT g.Geo, SUM(s.Amount) AS Total_Sales
FROM sales s
JOIN geo g ON g.GeoID = s.GeoID
GROUP BY g.Geo
ORDER BY Total_Sales DESC;

-- Sales by Salesperson
SELECT p.Salesperson, SUM(s.Amount) AS Total_Sales
FROM sales s
JOIN people p ON p.SPID = s.SPID
GROUP BY p.Salesperson
ORDER BY Total_Sales DESC;

-- Sales by Category
SELECT pr.Category, SUM(s.Amount) AS Total_Sales
FROM sales s
JOIN products pr ON pr.PID = s.PID
GROUP BY pr.Category
ORDER BY Total_Sales DESC;

-- Monthly Sales Trend
SELECT YEAR(SaleDate) AS Year, MONTH(SaleDate) AS Month,
SUM(Amount) AS Total_Sales
FROM sales
GROUP BY YEAR(SaleDate), MONTH(SaleDate)
ORDER BY Year, Month;


