-- 1. Add New Supplier
INSERT INTO Suppliers(CompanyName, ContactName, ContactTitle, Address, City, Country)
VALUES ("JetBrains", "Dave", "CEO", "The Docks", "Barcelona", "Spain");

-- 2. Add a new product provided by that supplier
INSERT INTO Products(ProductName, SupplierID, QuantityPerUnit, UnitPrice, UnitsInStock)
VALUES ("Ninjava" , "30", "1 Agent", "60" , "24");

-- List all products and their suppliers.
SELECT ProductName, SupplierID, UnitPrice
FROM Products;

-- Raise the price of your new product by 15%
UPDATE Products
SET UnitPrice = UnitPrice + (UnitPrice * .15)
WHERE SupplierID = "30";

-- List the products and prices of all products from that supplier.
SELECT SupplierID, ProductName, UnitPrice
FROM Products
WHERE SupplierID = "30";

-- Delete the new product.
DELETE FROM Products
WHERE SupplierID = "30";

-- Delete the new supplier.
DELETE FROM Suppliers
WHERE SupplierID = "30";

-- List all products
SELECT * 
FROM Products;

-- List all suppliers 
SELECT * 
FROM Suppliers;