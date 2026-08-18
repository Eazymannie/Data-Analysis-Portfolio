CREATE DATABASE MOVIES --MOVIES DATABASE--

--Creating the Database Movies and Successfully Importing my dataset 'Cleaned Movies Database' from 'Microsoft Excel into SSMS using the Import Wizard;
--I went ahead to write queries answering the most vital questions about this dataset, which i enumerated below in the Query Window.
---NOTE: TO VIEW THE COMMAND Hover your cursor and click on the query to show you the result set--------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------
--WHAT DOES THE IMPORTED DATA LOOKS LIKE--------------------------------------------------------------------------------------------------------------------
SELECT * FROM [Cleaned Movies Database]
--------------------------------------------------------------------------------------------------------------------------------------------------------------
--Total Movies Imported for Analysis--
----------------------------------------------------------------------------------------------------------------------------------------------------------
SELECT COUNT(*) AS [Total Movies] FROM [Cleaned Movies Database];
-----------------------------------------------------------------------------------------------------------------------------------------------------------
--Sum Of Total Revenue Gotten from all the Movies Imported For Analysis--
SELECT FORMAT (SUM(cast(Revenue as money)),'C','en-US') AS [TOTAL REVENUE] FROM [Cleaned Movies Database];
--------------------------------------------------------------------------------------------------------------------------------------------------------------
--Converted Revenue Column to Currency format--
--------------------------------------------------------------------------------------------------------------------------------------------------------------
SELECT [Movie Title], FORMAT (Revenue, 'C', 'en-US') AS [Formatted Revenue]
FROM [Cleaned Movies Database];
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
--Showing Top 10 Movies By Revenue IN Alphabetical Order On The Movie Title--
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
WITH TOP10MOVIES AS
(SELECT [Movie Title], format(Revenue, 'C','en-US') AS [Total revenue]
FROM [Cleaned Movies Database]
ORDER BY Revenue DESC
Offset 0 ROWS
FETCH NEXT 10 ROWS ONLY)
SELECT [Movie Title],[Total revenue]
FROM TOP10MOVIES
ORDER BY [Movie Title] ASC;
----------------------------------------------------------------------------------------------------------------------------------------------
--This shows Information about my imported table columns(properties about each column you are viewed in the first query); apply this query--
----------------------------------------------------------------------------------------------------------------------------------------------
EXEC sp_help [cleaned movies database];
---------------------------------------------------------------------------------------------------------------------------------------------
--Showing the Top 10 Movies By Popularity-----
-----------------------------------------------------------------------------------------------------------------------------------------------
WITH Top10PopularMovies AS
(SELECT [Movie Title],[Popularity] AS [Movie Popularity]
FROM [Cleaned Movies Database]
ORDER BY [Popularity] DESC
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY)
SELECT [Movie Title],[Movie Popularity] AS [Movie Popularity]
FROM Top10PopularMovies
ORDER BY [Movie Title] ASC;
-------------------------------------------------------------------------------------------------------------------------------------------------
--Showing Top 10 Movies By Vote Count--
-------------------------------------------------------------------------------------------------------------------------------------------------
WITH Top10MoviesByVoteCount AS
(SELECT [Movie Title],[vote count] AS [Vote Count]
FROM [Cleaned Movies Database]
ORDER BY [Vote Count] DESC
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY
)
SELECT [Movie Title],[Vote Count]
FROM Top10MoviesByVoteCount
ORDER BY [Movie Title] ASC;
---------------------------------------------------------------------------------------------------------------------------------------------------
----Top 10 Movies With The Highest Budget----------------
---------------------------------------------------------------------------------------------------------------------------------------------------
WITH Top10MoviesWithTheHighestBudget AS
(SELECT [Movie Title],format(Budget, 'C','en-US') AS MovieBudget
FROM [Cleaned Movies Database]
ORDER BY Budget DESC
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY)
SELECT [Movie Title],[MovieBudget]
FROM Top10MoviesWithTheHighestBudget
ORDER BY [Movie Title] ASC;
-----------------------------------------------------------------------------------------------------------------------------
---Year Of Movie Release By Movie Count And Revenue---
---------------------------------------------------------------------------------------------------------------------------------
SELECT [Year Of Release], COUNT(*)[Movie Title], FORMAT(SUM(revenue), 'C','en-US') as Total_revenue
FROM [Cleaned Movies Database]
GROUP BY [Year Of Release]
ORDER BY [Year Of Release] ASC;
-----------------------------------------------------------------------------------------------------------------------------------
---Month Of Release By Movie Count And Revenue-----
-----------------------------------------------------------------------------------------------------------------------------------
SELECT [Month Of Release], COUNT(*)[Movie Title], FORMAT(SUM(revenue),'C','en-US') as Totel_revenue
FROM [Cleaned Movies Database]
GROUP BY [Month Of Release]
ORDER BY
CASE[Month Of Release] 
	WHEN 'January' THEN 1
	WHEN 'February' THEN 2
	WHEN 'March' THEN 3
	WHEN 'April' THEN 4
	WHEN 'May' THEN 5
	WHEN 'June' THEN 6
	WHEN 'July' THEN 7
	WHEN 'August' THEN 8
	WHEN 'September' THEN 9
	WHEN 'October' THEN 10
	WHEN 'November' THEN 11
	WHEN 'December' THEN 12
END ASC;
------------------------------------------------------------------------------------------------------------------------------------
