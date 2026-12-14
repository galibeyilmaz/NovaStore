/* =====================================================================
   NovaStore E-Ticaret Veri Yönetim Sistemi
   Veri Tabanı ve SQL Projesi - SQL Server (T-SQL)
   Hazırlayan : Galibe Yilmaz
   Tarih      : Aralık 2026

   Script baştan sona (F5) tek seferde çalıştırılabilir.
   Tekrar çalıştırıldığında veri tabanını silip yeniden oluşturur.
   ===================================================================== */


/* =====================================================================
   BÖLÜM 1: VERİ TABANI TASARIMI (DDL)
   ===================================================================== */

-- 1. Veri tabanı oluşturma ------------------------------------------------
USE master;
GO

-- Script tekrar çalıştırılırsa eski veri tabanını kaldır
IF DB_ID('NovaStoreDB') IS NOT NULL
BEGIN
    ALTER DATABASE NovaStoreDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE NovaStoreDB;
END
GO

-- Türkçe karakterlerin (ş, ğ, ı, İ) varchar alanlarda doğru saklanması
-- ve doğru sıralanması için Turkish_CI_AS collation kullanılır.
CREATE DATABASE NovaStoreDB COLLATE Turkish_CI_AS;
GO

USE NovaStoreDB;
GO

-- 2. Tablolar -----------------------------------------------------------
-- Önce bağımsız (ana) tablolar: Categories, Customers
-- Sonra bağımlı tablolar     : Products, Orders, OrderDetails

-- A. Categories (Kategoriler)
CREATE TABLE Categories (
    CategoryID   INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);
GO

-- C. Customers (Müşteriler)
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName   VARCHAR(50),
    City       VARCHAR(20),
    Email      VARCHAR(100) CONSTRAINT UQ_Customers_Email UNIQUE
);
GO

-- B. Products (Ürünler)
CREATE TABLE Products (
    ProductID   INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2),
    Stock       INT CONSTRAINT DF_Products_Stock DEFAULT 0,
    CategoryID  INT CONSTRAINT FK_Products_Categories
                    FOREIGN KEY REFERENCES Categories(CategoryID)
);
GO

-- D. Orders (Siparişler)
CREATE TABLE Orders (
    OrderID     INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID  INT CONSTRAINT FK_Orders_Customers
                    FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate   DATETIME CONSTRAINT DF_Orders_OrderDate DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2)
);
GO

-- E. OrderDetails (Sipariş Detayları - Ara Tablo)
CREATE TABLE OrderDetails (
    DetailID  INT IDENTITY(1,1) PRIMARY KEY,
    OrderID   INT CONSTRAINT FK_OrderDetails_Orders
                  FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT CONSTRAINT FK_OrderDetails_Products
                  FOREIGN KEY REFERENCES Products(ProductID),
    Quantity  INT
);
GO


/* =====================================================================
   BÖLÜM 2: VERİ GİRİŞİ (DML - INSERT)
   ===================================================================== */

-- Görev 1: 5 adet kategori
INSERT INTO Categories (CategoryName) VALUES
('Elektronik'),     -- 1
('Giyim'),          -- 2
('Kitap'),          -- 3
('Kozmetik'),       -- 4
('Ev ve Yaşam');    -- 5
GO

-- Görev 2: Her kategoriden ürün (toplam 13 ürün)
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
('Kablosuz Kulaklık',       1299.90,  45, 1),  -- 1
('Akıllı Saat',             3499.00,  12, 1),  -- 2
('Bluetooth Hoparlör',       899.50,   8, 1),  -- 3
('Pamuklu Tişört',           249.90, 120, 2),  -- 4
('Kot Ceket',                899.00,  15, 2),  -- 5
('Kışlık Mont',             1899.00,   6, 2),  -- 6
('Suç ve Ceza',              145.00,  60, 3),  -- 7
('Simyacı',                  120.00,  18, 3),  -- 8
('Nutuk',                    210.00,  35, 3),  -- 9
('Nemlendirici Krem',        329.90,  25, 4),  -- 10
('Parfüm 50 ml',            1150.00,   9, 4),  -- 11
('Seramik Kupa Seti',        389.00,  40, 5),  -- 12
('Dekoratif Masa Lambası',   749.00,  14, 5);  -- 13
GO

-- Görev 3: 6 adet müşteri
INSERT INTO Customers (FullName, City, Email) VALUES
('Ahmet Yılmaz',  'İstanbul', 'ahmet.yilmaz@example.com'),  -- 1
('Ayşe Kaya',     'Ankara',   'ayse.kaya@example.com'),     -- 2
('Mehmet Demir',  'İzmir',    'mehmet.demir@example.com'),  -- 3
('Zeynep Çelik',  'Bursa',    'zeynep.celik@example.com'),  -- 4
('Emre Şahin',    'Antalya',  'emre.sahin@example.com'),    -- 5
('Elif Aydın',    'İstanbul', 'elif.aydin@example.com');    -- 6 (henüz siparişi yok)
GO

-- Görev 4: Farklı tarihlerde 10 sipariş
-- TotalAmount önce 0 girilir, detaylar eklendikten sonra hesaplanarak güncellenir.
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-09-14 10:25', 0),  -- 1
(2, '2026-09-28 14:10', 0),  -- 2
(3, '2026-10-05 09:45', 0),  -- 3
(1, '2026-10-19 20:30', 0),  -- 4
(4, '2026-10-30 11:00', 0),  -- 5
(5, '2026-11-08 16:20', 0),  -- 6
(2, '2026-11-17 13:05', 0),  -- 7
(3, '2026-11-25 18:40', 0),  -- 8
(1, '2026-12-02 12:15', 0),  -- 9
(4, '2026-12-09 15:50', 0);  -- 10
GO

-- Görev 4 (devam): Sipariş detayları
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), (1, 7, 2),
(2, 4, 3), (2, 10, 1),
(3, 2, 1),
(4, 12, 2), (4, 8, 1),
(5, 11, 1), (5, 10, 2),
(6, 6, 1), (6, 4, 2),
(7, 9, 1), (7, 7, 1), (7, 13, 1),
(8, 3, 2),
(9, 5, 1), (9, 2, 1),
(10, 13, 1), (10, 8, 2);
GO

-- Siparişlerin toplam tutarını detaylardan hesapla (Adet x Birim Fiyat)
UPDATE o
SET    o.TotalAmount = t.Toplam
FROM   Orders o
INNER JOIN (
    SELECT od.OrderID, SUM(od.Quantity * p.Price) AS Toplam
    FROM   OrderDetails od
    INNER JOIN Products p ON p.ProductID = od.ProductID
    GROUP BY od.OrderID
) t ON t.OrderID = o.OrderID;
GO

-- Kontrol: tablolardaki kayıt sayıları
SELECT 'Categories' AS Tablo, COUNT(*) AS KayitSayisi FROM Categories
UNION ALL SELECT 'Products',     COUNT(*) FROM Products
UNION ALL SELECT 'Customers',    COUNT(*) FROM Customers
UNION ALL SELECT 'Orders',       COUNT(*) FROM Orders
UNION ALL SELECT 'OrderDetails', COUNT(*) FROM OrderDetails;
GO


/* =====================================================================
   BÖLÜM 3: SORGULAMA VE ANALİZ (DQL - SELECT ve JOIN)
   ===================================================================== */

-- Sorgu 1 - Temel Listeleme
-- Stok miktarı 20'den az olan ürünlerin adı ve stoğu, stoğa göre AZALAN sırada.
SELECT ProductName AS UrunAdi,
       Stock       AS StokMiktari
FROM   Products
WHERE  Stock < 20
ORDER BY Stock DESC;
GO

-- Sorgu 2 - Veri Birleştirme (INNER JOIN)
-- Hangi müşteri hangi tarihte sipariş vermiş?
SELECT c.FullName    AS MusteriAdi,
       c.City        AS Sehir,
       o.OrderDate   AS SiparisTarihi,
       o.TotalAmount AS ToplamTutar
FROM   Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate;
GO

-- Sorgu 3 - Çoklu Birleştirme ve Detay Raporu
-- "Ahmet Yılmaz" isimli müşterinin aldığı ürünler, fiyatları ve kategorileri.
SELECT c.FullName     AS MusteriAdi,
       o.OrderID      AS SiparisNo,
       p.ProductName  AS UrunAdi,
       p.Price        AS Fiyat,
       od.Quantity    AS Adet,
       cat.CategoryName AS Kategori
FROM   Customers c
INNER JOIN Orders       o   ON o.CustomerID  = c.CustomerID
INNER JOIN OrderDetails od  ON od.OrderID    = o.OrderID
INNER JOIN Products     p   ON p.ProductID   = od.ProductID
INNER JOIN Categories   cat ON cat.CategoryID = p.CategoryID
WHERE  c.FullName = 'Ahmet Yılmaz'
ORDER BY o.OrderID, p.ProductName;
GO

-- Sorgu 4 - Gruplama ve Aggregate Fonksiyonlar
-- Hangi kategoride kaç ürün var? (LEFT JOIN: ürünü olmayan kategori de 0 ile görünür)
SELECT cat.CategoryName     AS Kategori,
       COUNT(p.ProductID)   AS UrunSayisi
FROM   Categories cat
LEFT JOIN Products p ON p.CategoryID = cat.CategoryID
GROUP BY cat.CategoryName
ORDER BY UrunSayisi DESC, Kategori;
GO

-- Sorgu 5 - Ciro Analizi
-- Her müşterinin toplam cirosu, en çok harcayandan en aza.
SELECT c.FullName           AS MusteriAdi,
       COUNT(o.OrderID)     AS SiparisSayisi,
       SUM(o.TotalAmount)   AS ToplamCiro
FROM   Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.FullName
ORDER BY ToplamCiro DESC;
GO

-- Sorgu 6 - Zaman Analizi
-- Bugünün tarihine göre siparişlerin üzerinden kaç gün geçti?
SELECT o.OrderID     AS SiparisNo,
       c.FullName    AS MusteriAdi,
       o.OrderDate   AS SiparisTarihi,
       DATEDIFF(DAY, o.OrderDate, GETDATE()) AS GecenGun
FROM   Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY GecenGun DESC;
GO


/* =====================================================================
   BÖLÜM 4: İLERİ SEVİYE VERİ TABANI NESNELERİ
   ===================================================================== */

-- 1. VIEW: Müşteri Adı, Sipariş Tarihi, Ürün Adı ve Adet bilgisini
--    tek tablo gibi getiren vw_SiparisOzet
CREATE VIEW vw_SiparisOzet
AS
SELECT c.FullName    AS MusteriAdi,
       o.OrderDate   AS SiparisTarihi,
       p.ProductName AS UrunAdi,
       od.Quantity   AS Adet
FROM   Customers c
INNER JOIN Orders       o  ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od ON od.OrderID   = o.OrderID
INNER JOIN Products     p  ON p.ProductID  = od.ProductID;
GO

-- View kullanımı
SELECT * FROM vw_SiparisOzet ORDER BY SiparisTarihi;
GO

-- 2. BACKUP: NovaStoreDB veri tabanının C:\Yedek\ klasörüne yedeği
-- Not: C:\Yedek klasörü önceden oluşturulmuş olmalı ve SQL Server
--      servis hesabının bu klasöre yazma izni bulunmalıdır.
BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Yedek\NovaStoreDB.bak'
WITH FORMAT,
     INIT,
     NAME = 'NovaStoreDB - Tam Yedek',
     STATS = 10;
GO
