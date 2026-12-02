DROP DATABASE IF EXISTS ECommerceDB;

CREATE DATABASE ECommerceDB;

USE ECommerceDB;

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Category (
    Category_ID INT PRIMARY KEY,
    Category_Name VARCHAR(50)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Total_Amount DECIMAL(10,2),
    Order_Status VARCHAR(30),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Price DECIMAL(10,2),
    Category_ID INT,
    FOREIGN KEY (Category_ID) REFERENCES Category(Category_ID)
);

CREATE TABLE Order_Items (
    Order_Item_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

INSERT INTO Customer VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai'),
(2, 'Priya', 'priya@gmail.com', 'Madurai'),
(3, 'Kumar', 'kumar@gmail.com', 'Coimbatore'),
(4, 'Divya', 'divya@gmail.com', 'Trichy'),
(5, 'Rahul', 'rahul@gmail.com', 'Thoothukudi'),
(6, 'Vijay', 'vijay@gmail.com', 'Tirunelveli');

INSERT INTO Category VALUES
(1, 'Electronics'),
(2, 'Mobiles'),
(3, 'Accessories'),
(4, 'Smart Devices');

INSERT INTO Orders VALUES
(101, 1, '2026-01-10', 55000, 'Delivered'),
(102, 2, '2026-01-12', 30000, 'Delivered'),
(103, 1, '2026-01-15', 1500, 'Pending'),
(104, 3, '2026-01-18', 2500, 'Delivered'),
(105, 4, '2026-01-20', 45000, 'Processing'),
(106, 2, '2026-02-05', 15000, 'Delivered'),
(107, 5, '2026-02-10', 5000, 'Delivered'),
(108, 3, '2026-02-15', 30000, 'Delivered');

INSERT INTO Product VALUES
(1, 'Laptop', 55000, 1),
(2, 'Mobile', 15000, 2),
(3, 'Headphones', 1500, 3),
(4, 'Keyboard', 2500, 3),
(5, 'Smart Watch', 5000, 4),
(6, 'Tablet', 30000, 1);

INSERT INTO Order_Items VALUES
(1, 101, 1, 1),
(2, 102, 2, 2),
(3, 103, 3, 1),
(4, 104, 4, 1),
(5, 105, 2, 3),
(6, 106, 2, 1),
(7, 107, 5, 1),
(8, 108, 6, 1);


SELECT COUNT(*) AS Total_Orders
FROM Orders;


SELECT SUM(Total_Amount) AS Total_Revenue
FROM Orders;


SELECT AVG(Total_Amount) AS Average_Order_Value
FROM Orders;


SELECT MAX(Total_Amount) AS Highest_Order,
MIN(Total_Amount) AS Lowest_Order
FROM Orders;


SELECT SUM(Total_Amount) AS Total_Sales
FROM Orders
WHERE Order_Date BETWEEN '2026-01-01' AND '2026-01-31';


SELECT Customer_ID,
COUNT(Order_ID) AS Total_Orders,
SUM(Total_Amount) AS Total_Spending,
AVG(Total_Amount) AS Average_Spending
FROM Orders
GROUP BY Customer_ID;


SELECT Customer.Customer_Name,
SUM(Orders.Total_Amount) AS Total_Spending
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Spending DESC;


SELECT Customer.Customer_Name,
COUNT(Orders.Order_ID) AS Total_Orders
FROM Customer
LEFT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Orders DESC;


SELECT Customer.Customer_Name,
SUM(Orders.Total_Amount) AS Total_Spending
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Spending DESC
LIMIT 5;


SELECT Customer.Customer_Name,
COUNT(Orders.Order_ID) AS Total_Orders
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Orders DESC
LIMIT 1;


SELECT Product.Product_Name,
SUM(Order_Items.Quantity) AS Total_Sold
FROM Product
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Product.Product_ID, Product.Product_Name
ORDER BY Total_Sold DESC;


SELECT Product.Product_Name,
SUM(Order_Items.Quantity * Product.Price) AS Total_Revenue
FROM Product
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Product.Product_ID, Product.Product_Name
ORDER BY Total_Revenue DESC;


SELECT Product.Product_Name,
COALESCE(SUM(Order_Items.Quantity), 0) AS Total_Sold
FROM Product
LEFT JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Product.Product_ID, Product.Product_Name
ORDER BY Total_Sold ASC;


SELECT Category.Category_Name,
SUM(Order_Items.Quantity * Product.Price) AS Category_Sales
FROM Category
JOIN Product ON Category.Category_ID = Product.Category_ID
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Category.Category_ID, Category.Category_Name;


SELECT Category.Category_Name,
SUM(Order_Items.Quantity) AS Products_Sold
FROM Category
JOIN Product ON Category.Category_ID = Product.Category_ID
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Category.Category_ID, Category.Category_Name;


SELECT Category.Category_Name,
SUM(Order_Items.Quantity * Product.Price) AS Total_Revenue
FROM Category
JOIN Product ON Category.Category_ID = Product.Category_ID
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Category.Category_ID, Category.Category_Name
ORDER BY Total_Revenue DESC
LIMIT 1;


SELECT Category.Category_Name,
AVG(Product.Price) AS Average_Product_Price
FROM Category
JOIN Product ON Category.Category_ID = Product.Category_ID
GROUP BY Category.Category_ID, Category.Category_Name;


SELECT
SUM(Total_Amount) AS Total_Sales,
COUNT(Order_ID) AS Number_Of_Orders,
AVG(Total_Amount) AS Average_Order_Value,
MAX(Total_Amount) AS Highest_Order_Value
FROM Orders;


SELECT Customer.Customer_Name,
COUNT(Orders.Order_ID) AS Number_Of_Orders,
SUM(Orders.Total_Amount) AS Total_Spending
FROM Customer
LEFT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name;


SELECT Product.Product_Name,
COALESCE(SUM(Order_Items.Quantity), 0) AS Quantity_Sold,
COALESCE(SUM(Order_Items.Quantity * Product.Price), 0) AS Revenue_Generated
FROM Product
LEFT JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Product.Product_ID, Product.Product_Name;


SELECT Category.Category_Name,
COALESCE(SUM(Order_Items.Quantity), 0) AS Total_Products_Sold,
COALESCE(SUM(Order_Items.Quantity * Product.Price), 0) AS Total_Revenue
FROM Category
LEFT JOIN Product ON Category.Category_ID = Product.Category_ID
LEFT JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Category.Category_ID, Category.Category_Name;