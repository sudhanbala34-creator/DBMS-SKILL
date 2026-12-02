CREATE DATABASE ECommerceDB;

USE ECommerceDB;

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Email VARCHAR(100),
    City VARCHAR(50)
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
    Category_ID INT
);

CREATE TABLE Order_Items (
    Order_Item_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Order_ID INT,
    Payment_Mode VARCHAR(30),
    Payment_Status VARCHAR(30),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

INSERT INTO Customer VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai'),
(2, 'Priya', 'priya@gmail.com', 'Madurai'),
(3, 'Kumar', 'kumar@gmail.com', 'Coimbatore'),
(4, 'Divya', 'divya@gmail.com', 'Trichy'),
(5, 'Rahul', 'rahul@gmail.com', 'Thoothukudi');

INSERT INTO Orders VALUES
(101, 1, '2026-01-10', 55000, 'Delivered'),
(102, 2, '2026-01-12', 30000, 'Delivered'),
(103, 1, '2026-01-15', 1500, 'Pending'),
(104, 3, '2026-01-18', 2500, 'Delivered'),
(105, 4, '2026-01-20', 45000, 'Processing');

INSERT INTO Product VALUES
(1, 'Laptop', 55000, 1),
(2, 'Mobile', 15000, 2),
(3, 'Headphones', 1500, 3),
(4, 'Keyboard', 2500, 3),
(5, 'Smart Watch', 5000, 4);

INSERT INTO Order_Items VALUES
(1, 101, 1, 1),
(2, 102, 2, 2),
(3, 103, 3, 1),
(4, 104, 4, 1),
(5, 105, 2, 3);

INSERT INTO Payment VALUES
(1, 101, 'UPI', 'Success'),
(2, 102, 'Credit Card', 'Success'),
(3, 103, 'Cash', 'Pending'),
(4, 104, 'UPI', 'Success'),
(5, 105, 'Debit Card', 'Success');


SELECT Customer.Customer_Name, Orders.Order_ID, Orders.Order_Date, Orders.Total_Amount
FROM Customer
INNER JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID;


SELECT Orders.Order_ID, Orders.Total_Amount, Payment.Payment_Mode, Payment.Payment_Status
FROM Orders
INNER JOIN Payment ON Orders.Order_ID = Payment.Order_ID;


SELECT Customer.Customer_Name, Product.Product_Name, Order_Items.Quantity
FROM Customer
INNER JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
INNER JOIN Order_Items ON Orders.Order_ID = Order_Items.Order_ID
INNER JOIN Product ON Order_Items.Product_ID = Product.Product_ID;


SELECT Customer.Customer_Name, Orders.Order_ID, Orders.Total_Amount
FROM Customer
LEFT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID;


SELECT Customer.Customer_Name
FROM Customer
LEFT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
WHERE Orders.Order_ID IS NULL;


SELECT Product.Product_Name, Order_Items.Quantity
FROM Product
LEFT JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID;


SELECT Customer.Customer_Name, Orders.Order_ID, Orders.Total_Amount
FROM Customer
RIGHT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID;


SELECT Orders.Order_ID, Customer.Customer_Name
FROM Customer
RIGHT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
WHERE Customer.Customer_ID IS NULL;


SELECT Orders.Order_ID, Orders.Total_Amount, Payment.Payment_Mode, Payment.Payment_Status
FROM Orders
RIGHT JOIN Payment ON Orders.Order_ID = Payment.Order_ID;


SELECT Customer.Customer_Name, Product.Product_Name, Order_Items.Quantity,
Orders.Order_Date, Orders.Total_Amount, Payment.Payment_Status
FROM Customer
INNER JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
INNER JOIN Order_Items ON Orders.Order_ID = Order_Items.Order_ID
INNER JOIN Product ON Order_Items.Product_ID = Product.Product_ID
INNER JOIN Payment ON Orders.Order_ID = Payment.Order_ID;


SELECT Customer.Customer_Name, Product.Product_Name
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
JOIN Order_Items ON Orders.Order_ID = Order_Items.Order_ID
JOIN Product ON Order_Items.Product_ID = Product.Product_ID
WHERE Customer.Customer_Name = 'Arun';


SELECT Customer.Customer_Name, SUM(Orders.Total_Amount) AS Total_Spending
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name;


SELECT Customer.Customer_Name, COUNT(Orders.Order_ID) AS Total_Orders
FROM Customer
LEFT JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name;


SELECT Customer.Customer_Name, Orders.Order_ID, Orders.Order_Date, Orders.Total_Amount
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
WHERE Orders.Order_Date = (
    SELECT MAX(O2.Order_Date)
    FROM Orders O2
    WHERE O2.Customer_ID = Customer.Customer_ID
);


SELECT Customer.Customer_Name, Orders.Order_ID, Orders.Order_Date, Orders.Order_Status
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID;


SELECT Product.Product_Name,
SUM(Order_Items.Quantity) AS Quantity_Sold,
SUM(Order_Items.Quantity * Product.Price) AS Total_Revenue
FROM Product
JOIN Order_Items ON Product.Product_ID = Order_Items.Product_ID
GROUP BY Product.Product_ID, Product.Product_Name;


SELECT Payment.Payment_Mode,
COUNT(Payment.Payment_ID) AS Total_Transactions,
SUM(CASE WHEN Payment.Payment_Status = 'Success' THEN 1 ELSE 0 END) AS Successful_Payments
FROM Payment
GROUP BY Payment.Payment_Mode;


SELECT Customer.Customer_Name, SUM(Orders.Total_Amount) AS Total_Spending
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Spending DESC;


SELECT Customer.Customer_Name, COUNT(Orders.Order_ID) AS Total_Orders
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Total_Orders DESC;


SELECT Customer.Customer_Name, SUM(Orders.Total_Amount) AS Highest_Spending
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
GROUP BY Customer.Customer_ID, Customer.Customer_Name
ORDER BY Highest_Spending DESC
LIMIT 1;