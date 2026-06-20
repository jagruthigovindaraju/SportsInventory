use sportsinventory;
-- 1. Display all equipment.
select * from equipment;

-- 2. Show all customers.
select * from customer;

-- 3. Show all transactions
select * from transactions;

-- 4. Show equipment names and prices
select equipmentName,price
from equipment;

-- 5. Find equipment costing more than 3000
select equipmentName, price
from equipment
where price > 3000;

-- 6. Show customers older than 28
select customerName, age
from customer
where age > 28;

-- 7. Find cricket equipment
select * 
from equipment
where category = 'cricket';

-- 8. Sort equipment by price (high to low)
select *
from equipment
order by price desc;

-- 9. Count total customers
select count(*) 'Total_customers'
from customer;

-- 10. Find total equipment items
select count(*) 'Total equipment'
from equipment;

-- 11. Calculate total sales revenue
select sum(totalprice) 'sales revenue'
from transactions;

-- 12. Find average equipment price
select avg(price) 'Average price'
from equipment;

-- 13. Find highest priced equipment
select max(price) 'Highest price'
from equipment;

-- 14. Find lowest priced equipment
select min(price) 'lowest price'
from equipment;

-- 15. Show equipment and quantity sold
select e.equipmentname,t.quantitysold
from equipment e, transactions t
where e.equipmentid = t.equipmentid;

-- 16. Show customer name and equipment purchased
select c.customername, e.equipmentname
from customer c,equipment e,transactions t
where c.customerid = t.customerid and t.equipmentid = e.equipmentid;

-- 17. Show full transaction details
select c.customername,e.equipmentname,t.quantitysold,t.totalprice
from transactions t, customer c, equipment e
where c.customerid = t.customerid and t.equipmentid = e.equipmentid;

-- 18. Find total quantity sold for each equipment
select equipmentid,sum(quantitysold) 'Total quantity sold'
from transactions
group by equipmentid;

-- 19. Find revenue generated per equipment
select e.equipmentname,sum(t.totalprice) 'revenue'
from equipment e, transactions t
where e.equipmentid= t.equipmentid
group by e.equipmentname;

-- 20. Find customers who bought more than 2 items
select c.customername,sum(t.quantitysold) 'Items'
from customer c,transactions t
where c.customerid=t.customerid 
group by c.customername
having sum(t.quantitysold) > 2;

-- 21. Show number of transactions per customer
select c.customername,count(t.transactionid) 'Total transactions'
from customer c,transactions t
where c.customerid=t.customerid 
group by c.customername;

-- 22. Find customers who bought cricket equipment
select distinct c.customername
from customer c,equipment e,transactions t
where c.customerid=t.customerid and e.equipmentid=t.equipmentid and category like '%cricket%';

-- 23. Find most expensive equipment
select equipmentname,price
from equipment
where price = (select max(price) from equipment) ;

-- 24. Find customers who made transactions
select customername
from customer
where customerid in (select customerid 
from transactions);

-- 25. Show equipment never sold
select equipmentname
from equipment 
where equipmentid not in (select equipmentid
from transactions);

-- 26. Show transaction details with purchase date
select * 
from transactions
order by purchasedate;

-- 27. Find transactions after Feb 20, 2025
select * 
from transactions
where purchasedate > '2025-02-20';

-- 28. Create a view for sales report
create view SalesReport as
select c.customername,e.equipmentname,t.quantitysold,t.totalprice
from customer c,equipment e, transactions t
where c.customerid=t.customerid and e.equipmentid=t.equipmentid;

select * from salesreport;

-- 29. Create stored procedure to get customer transactions

delimiter //
create procedure getCustomerTransactions (in cust_id int)
begin
select * 
from transactions
where customerid = cust_id;
end //

delimiter ;

CALL GetCustomerTransactions(2034);

-- 30. Find top selling equipment
select e.equipmentname,sum(t.quantitysold) as top_equipment
from equipment e,transactions t
group by e.equipmentname
order by top_equipment desc
limit 1;



