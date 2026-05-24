SELECT TOP 10 *
FROM ecommerce_data;

SELECT COUNT(*) AS TotalRows
FROM ecommerce_data;

SELECT DISTINCT Product
FROM ecommerce_data;

SELECT DISTINCT PaymentMethod
FROM ecommerce_data;

SELECT DISTINCT OrderStatus
FROM ecommerce_data;

SELECT COUNT(*) AS TotalOrders
FROM ecommerce_data;

SELECT 
    Product,
    SUM(Quantity) AS TotalSold
FROM ecommerce_data
GROUP BY Product
ORDER BY TotalSold DESC;

SELECT 
    SUM(TotalPrice) AS TotalRevenue
FROM ecommerce_data;

SELECT 
    AVG(TotalPrice) AS AverageOrderValue
FROM ecommerce_data;

SELECT 
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM ecommerce_data
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

SELECT 
    PaymentMethod,
    COUNT(*) AS TotalOrders
FROM ecommerce_data
GROUP BY PaymentMethod
ORDER BY TotalOrders DESC;

SELECT 
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM ecommerce_data
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

SELECT 
    CustomerID,
    SUM(TotalPrice) AS TotalSpent
FROM ecommerce_data
GROUP BY CustomerID
ORDER BY TotalSpent DESC;

SELECT 
    ReferralSource,
    COUNT(*) AS TotalCustomers
FROM ecommerce_data
GROUP BY ReferralSource
ORDER BY TotalCustomers DESC;

SELECT *
FROM ecommerce_data
WHERE TotalPrice > 1000;

SELECT *
FROM ecommerce_data
WHERE OrderStatus = 'Delivered';

SELECT 
    CustomerID,
    SUM(TotalPrice) AS TotalSpent
FROM ecommerce_data
GROUP BY CustomerID
HAVING SUM(TotalPrice) > 5000
ORDER BY TotalSpent DESC;

SELECT 
    Product,
    SUM(Quantity) AS TotalSold
FROM ecommerce_data
GROUP BY Product
HAVING SUM(Quantity) > 50
ORDER BY TotalSold DESC;

SELECT *
FROM ecommerce_data
WHERE TotalPrice BETWEEN 500 AND 2000;

SELECT *
FROM ecommerce_data
WHERE CouponCode IS NOT NULL;

SELECT *
FROM ecommerce_data
WHERE CouponCode IS NULL;

SELECT *
FROM ecommerce_data
WHERE PaymentMethod = 'Credit Card';

SELECT *
FROM ecommerce_data
WHERE ShippingAddress LIKE '%928 Main St%';

SELECT 
    Product,
    SUM(TotalPrice) AS Revenue
FROM ecommerce_data
GROUP BY Product
ORDER BY Revenue DESC;

SELECT 
    AVG(ItemsInCart) AS AverageItemsInCart
FROM ecommerce_data;

SELECT TOP 5
    CustomerID,
    SUM(TotalPrice) AS TotalSpent
FROM ecommerce_data
GROUP BY CustomerID
ORDER BY TotalSpent DESC;