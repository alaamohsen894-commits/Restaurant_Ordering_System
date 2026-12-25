use restaurant_db;
#select all orders placed on a specific day
SELECT order_id,orderDate,type,status
from orders
where orderDate='2026-12-01'
order by order_id;

#select orders details
select O.Order_ID,O.OrderDate,M.itemName,oi.Quantity,oi.PriceOrder,
(oi.quantity * oi.priceOrder)As Item_Total
from orders as o inner join  orderitem as oi
on o.order_ID=oi.order_ID
inner join menuitem as m
on oi.item_id =m.item_id;
 
 # select the best selling items
 select m.itemName,sum(oi.quantity) as Total_Quantity
 FROM menuitem as m
 inner join orderitem as oi
 on m.item_id=oi.item_id
 GROUP by m.item_id,m.itemName
 ORDER BY Total_Quantity desc;

 #total sales for each day
 SELECT o.orderDate,sum(oi.quantity*oi.PriceOrder) as Total_Salaes
FROM orders as o
 LEFT join orderitem as oi
on o.order_ID=oi.order_ID
GROUP BY o.orderDate
ORDER BY o.orderDate ;

# select most expensive item
select Item_id,ItemName,Price
from menuitem
where price =(select max(price)
from menuitem);

#select items that have never been ordered
SELECT Item_id,ItemName,Price
from menuitem
WHERE Item_id not in (select Item_id FROM orderitem)
ORDER BY itemName;

#select each category WITH the number of menuitem
select c.CategoryName,count(mi.item_id)  as ItemsCount
from category as C
inner join  menuitem as mi 
on C.category_id=mi.category_id
GROUP by C.category_id
ORDER BY ItemsCount DESC;
