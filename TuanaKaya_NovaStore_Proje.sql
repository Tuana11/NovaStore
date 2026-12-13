-- BÖLÜM 1: Veri Tabanı Tasarımı (DDL)
USE master;
GO
IF DB_ID('NovaStoreDB') IS NOT NULL
BEGIN
    ALTER DATABASE NovaStoreDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE NovaStoreDB;
END
GO
CREATE DATABASE NovaStoreDB COLLATE Turkish_CI_AS;
GO
USE NovaStoreDB;
GO

-- A.Categories Tablosu
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- C.Customers Tablosu
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(50),
    City VARCHAR(20),
    Email VARCHAR(100) UNIQUE
);

-- B.Products Tablosu
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT 0,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- D.Orders Tablosu
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- E.OrderDetails Tablosu
CREATE TABLE OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    Quantity INT,
    OrderID INT,
    ProductID INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


-- BÖLÜM 2: Veri Girişi (DML)
-- Görev 1: Kategoriler
INSERT INTO Categories (CategoryName) VALUES
(N'Elektronik'), (N'Giyim'), (N'Kitap'), (N'Kozmetik'), (N'Ev ve Yaşam');

-- Görev 2: Ürünler
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
(N'Kablosuz Kulaklık', 1250.00, 35, 1),
(N'Akıllı Saat', 3499.90, 12, 1),
(N'Bluetooth Hoparlör', 899.50, 8, 1),
(N'Kot Pantolon', 749.99, 40, 2),
(N'Kapüşonlu Sweatshirt', 599.00, 18, 2),
(N'Suç ve Ceza', 145.00, 60, 3),
(N'Simyacı', 120.00, 15, 3),
(N'Nutuk', 210.00, 25, 3),
(N'Nemlendirici Krem', 289.90, 30, 4),
(N'Parfüm', 1150.00, 5, 4),
(N'Seramik Kupa Seti', 349.00, 22, 5),
(N'Masa Lambası', 679.00, 10, 5);

-- Görev 3: Müşteriler
INSERT INTO Customers (FullName, City, Email) VALUES
(N'Ahmet Yılmaz', N'İstanbul', 'ahmet.yilmaz@mail.com'),
(N'Ayşe Demir', N'Ankara', 'ayse.demir@mail.com'),
(N'Mehmet Kaya', N'İzmir', 'mehmet.kaya@mail.com'),
(N'Zeynep Çelik', N'Bursa', 'zeynep.celik@mail.com'),
(N'Can Öztürk', N'Antalya', 'can.ozturk@mail.com'),
(N'Elif Şahin', N'Eskişehir', 'elif.sahin@mail.com');

-- Görev 4: Siparişler
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '20260905 14:20', 1540.00),
(2, '20260918 10:05', 1329.79),
(1, '20261002 19:45', 3499.90),
(3, '20261011 12:30', 570.00),
(4, '20261025 16:10', 1439.90),
(5, '20261103 09:15', 1377.00),
(2, '20261114 21:00', 1498.50),
(3, '20261122 13:40', 2500.00),
(1, '20261201 11:25', 1318.00),
(4, '20261208 18:55', 704.00);

-- Görev 4: Sipariş Detayları
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), (1, 6, 2),
(2, 4, 1), (2, 9, 2),
(3, 2, 1),
(4, 7, 3), (4, 8, 1),
(5, 10, 1), (5, 9, 1),
(6, 11, 2), (6, 12, 1),
(7, 3, 1), (7, 5, 1),
(8, 1, 2),
(9, 5, 2), (9, 7, 1),
(10, 6, 1), (10, 11, 1), (10, 8, 1);


-- BÖLÜM 3: Sorgulama ve Analiz
-- Sorgu 1 - Temel Listeleme
SELECT ProductName, Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;

-- Sorgu 2 - Veri Birleştirme (Join)
SELECT c.FullName, c.City, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID;

-- Sorgu 3 - Çoklu Birleştirme ve Detay Raporu
SELECT p.ProductName, p.Price, cat.CategoryName
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON p.ProductID = od.ProductID
INNER JOIN Categories cat ON cat.CategoryID = p.CategoryID
WHERE c.FullName = N'Ahmet Yılmaz';

-- Sorgu 4 - Gruplama ve Aggregate Fonksiyonlar
SELECT cat.CategoryName, COUNT(p.ProductID) AS UrunSayisi
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName;

-- Sorgu 5 - Ciro Analizi
SELECT c.FullName, SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c   
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName
ORDER BY ToplamCiro DESC;

-- Sorgu 6 - Zaman Analizi
SELECT OrderID, OrderDate, DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGun
FROM Orders;

-- BÖLÜM 4: İleri Seviye Nesneler
-- View
GO
CREATE OR ALTER VIEW vw_SiparisOzet AS
SELECT c.FullName, o.OrderDate, p.ProductName, od.Quantity
FROM Customers c    
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON p.ProductID = od.ProductID;
GO

SELECT * FROM vw_SiparisOzet;

-- Yedekleme (Backup) - NovaStoreDB'nin C:\Yedek\ klasörüne yedeği
-- Not: Mac/Docker'da '/var/opt/mssql/data/NovaStoreDB.bak' yoluyla test edildi.
BACKUP DATABASE NovaStoreDB TO DISK = 'C:\Yedek\NovaStoreDB.bak';



