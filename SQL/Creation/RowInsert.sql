
USE EcommerceAnalyticsDB;
GO


INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, City, Province, RegistrationDate)
VALUES
(1, 'John', 'Smith', 'john@gmail.com', 'Toronto', 'Ontario', '2025-01-10'),
(2, 'Sarah', 'Johnson', 'sarah@gmail.com', 'Mississauga', 'Ontario', '2025-02-15'),
(3, 'Michael', 'Brown', 'michael@gmail.com', 'Brampton', 'Ontario', '2025-03-20'),
(4, 'Emily', 'Davis', 'emily@gmail.com', 'Ottawa', 'Ontario', '2025-04-05'),
(5, 'David', 'Wilson', 'david@gmail.com', 'Vancouver', 'British Columbia', '2025-04-18'),
(6, 'Jessica', 'Taylor', 'jessica@gmail.com', 'Calgary', 'Alberta', '2025-05-12'),
(7, 'Daniel', 'Anderson', 'daniel@gmail.com', 'Montreal', 'Quebec', '2025-06-01'),
(8, 'Amanda', 'Thomas', 'amanda@gmail.com', 'Toronto', 'Ontario', '2025-06-20'),
(9, 'Chris', 'Jackson', 'chris@gmail.com', 'Hamilton', 'Ontario', '2025-07-11'),
(10, 'Olivia', 'White', 'olivia@gmail.com', 'Edmonton', 'Alberta', '2025-08-03');
GO


INSERT INTO Categories (CategoryID, CategoryName)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Sports'),
(5, 'Beauty');
GO


INSERT INTO Products
(ProductID, ProductName, CategoryID, UnitPrice, StockQuantity)
VALUES
(1, 'Laptop', 1, 1200.00, 25),
(2, 'Wireless Headphones', 1, 150.00, 50),
(3, 'Smartphone', 1, 950.00, 30),
(4, 'T-Shirt', 2, 25.00, 100),
(5, 'Jeans', 2, 65.00, 60),
(6, 'Coffee Maker', 3, 90.00, 35),
(7, 'Blender', 3, 70.00, 40),
(8, 'Running Shoes', 4, 110.00, 45),
(9, 'Yoga Mat', 4, 35.00, 75),
(10, 'Skincare Set', 5, 55.00, 80);
GO


INSERT INTO Orders
(OrderID, CustomerID, OrderDate, OrderStatus)
VALUES
(101, 1, '2025-09-01', 'Delivered'),
(102, 2, '2025-09-03', 'Delivered'),
(103, 3, '2025-09-05', 'Shipped'),
(104, 4, '2025-09-07', 'Delivered'),
(105, 5, '2025-09-10', 'Cancelled'),
(106, 1, '2025-09-15', 'Delivered'),
(107, 6, '2025-09-18', 'Delivered'),
(108, 7, '2025-09-20', 'Shipped'),
(109, 8, '2025-10-02', 'Delivered'),
(110, 9, '2025-10-05', 'Processing'),
(111, 10, '2025-10-08', 'Delivered'),
(112, 2, '2025-10-12', 'Delivered'),
(113, 3, '2025-10-15', 'Delivered'),
(114, 4, '2025-10-18', 'Cancelled'),
(115, 5, '2025-10-22', 'Delivered');
GO


INSERT INTO OrderItems
(OrderItemID, OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 101, 1, 1, 1200.00),
(2, 101, 2, 1, 150.00),
(3, 102, 4, 2, 25.00),
(4, 103, 3, 1, 950.00),
(5, 104, 6, 1, 90.00),
(6, 105, 8, 1, 110.00),
(7, 106, 2, 2, 150.00),
(8, 107, 5, 1, 65.00),
(9, 108, 9, 2, 35.00),
(10, 109, 10, 1, 55.00),
(11, 110, 7, 1, 70.00),
(12, 111, 1, 1, 1200.00),
(13, 112, 4, 3, 25.00),
(14, 113, 3, 1, 950.00),
(15, 114, 6, 2, 90.00),
(16, 115, 8, 1, 110.00);
GO



INSERT INTO Payments
(PaymentID, OrderID, PaymentDate, PaymentMethod, PaymentAmount, PaymentStatus)
VALUES
(1, 101, '2025-09-01', 'Credit Card', 1350.00, 'Completed'),
(2, 102, '2025-09-03', 'PayPal', 50.00, 'Completed'),
(3, 103, '2025-09-05', 'Credit Card', 950.00, 'Completed'),
(4, 104, '2025-09-07', 'Debit Card', 90.00, 'Completed'),
(5, 105, '2025-09-10', 'Credit Card', 110.00, 'Refunded'),
(6, 106, '2025-09-15', 'PayPal', 300.00, 'Completed'),
(7, 107, '2025-09-18', 'Credit Card', 65.00, 'Completed'),
(8, 108, '2025-09-20', 'Debit Card', 70.00, 'Completed'),
(9, 109, '2025-10-02', 'Credit Card', 55.00, 'Completed'),
(10, 110, '2025-10-05', 'PayPal', 70.00, 'Pending'),
(11, 111, '2025-10-08', 'Credit Card', 1200.00, 'Completed'),
(12, 112, '2025-10-12', 'Debit Card', 75.00, 'Completed'),
(13, 113, '2025-10-15', 'Credit Card', 950.00, 'Completed'),
(14, 114, '2025-10-18', 'PayPal', 180.00, 'Refunded'),
(15, 115, '2025-10-22', 'Credit Card', 110.00, 'Completed');
GO
