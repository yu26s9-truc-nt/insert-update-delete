-- 1
INSERT INTO Suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage) VALUES ("Example Company","John Doe","Sales Manager","123 Example Street","Seattle","WA","98101","USA","123-456-7890","123-456-7891","http://www.example.com");

-- 2
INSERT INTO Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued) VALUES (
	"Example Product", 
	 (SELECT SupplierID FROM Suppliers WHERE CompanyName = "Example Company"),
	 1,
	 "10 boxes x 20 bags",
	 19.9900,
	 50,
	 0,
	 10,
	 b'0'
);

-- 3
SELECT *
FROM Products
JOIN Suppliers ON Products.SupplierID = Suppliers.SupplierID

-- 4
UPDATE Products SET UnitPrice = UnitPrice * 1.15 WHERE ProductName = "Example Product";

-- 5
SELECT *
FROM Products
JOIN Suppliers ON Products.SupplierID = Suppliers.SupplierID
WHERE Suppliers.CompanyName = "Example Company";

-- 6
DELETE 
FROM Products
WHERE ProductName = "Example Product";

-- 7
DELETE
FROM Suppliers
WHERE CompanyName = "Example Company";

-- 8
SELECT *
FROM Products;

-- 9
SELECT *
FROM Suppliers;