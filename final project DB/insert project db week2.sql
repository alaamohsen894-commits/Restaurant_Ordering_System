use restaurant_db;
INSERT into Category(Category_id,CategoryName) VALUES
(1,'Main Courses'),
(2,'Appetizers'),
(3,'Desserts'),
(4,'Drinks'),
(5,'Sides'),
(6,'Seasonal Specials');

INSERT into Orders(Order_id,OrderDate,Type,TableNumber,Status) VALUES
(1001,'2026-12-01','Dine_in',4,'completed'),
(1002,'2026-12-01','Takeaway',null,'Completed'),
(1003,'2026-12-02','Dine_in',2,'preparing'),
(1004,'2026-12-02','Takeaway',null,'Completed'),
(1005,'2026-12-02','Dine_in',7,'pending');

INSERT into MenuItem(Item_id,ItemName,Price,Availability,Category_id) VALUES
(101,'Grilled Chicken',240.00,1,1),
(102,'Beef Burger',180.00,1,1),
(103,'French fries',60.00,1,5),
(104,'Chocolate Cake',110.00,1,3),
(105,'Lemonade',70.00,1,4);

INSERT into OrderItem(Order_id,Item_id,Quantity,PriceOrder) VALUES
(1001,101,2,240.00),
(1001,103,1,60.00),
(1002,102,2,180.00),
(1003,101,1,240.00),
(1003,105,2,70.00),
(1005,102,1,180.00);


UPDATE MenuItem
set Availability =0
where Item_id=105;

DELETE from Category
WHERE Category_id =6;

SELECT*
FROM Orders 
WHERE date(orderDate)='2026-12-2';

SELECT M.Item_id,M.ItemName,sum(Oi.Quantity)
as TotalQuantitySold
from MenuItem as M inner join OrderItem as Oi
on M.Item_id= Oi.Item_id
GROUP by M.Item_id,M.ItemName
ORDER BY TotalQuantitySold desc;

Select DATE(o.OrderDate) as salesDay,sum(Oi.Quantity*Oi.PriceOrder) as TotalSales
from Orders AS O INNER join OrderItem as Oi
on oi.order_id=o.order_id
GROUP by date(o.OrderDate)
ORDER BY salesDay;



