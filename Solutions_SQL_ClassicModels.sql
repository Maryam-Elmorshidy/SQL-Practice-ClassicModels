/*Questions*/
/*Level 1: Basic SQL*/


/*1. Display all customers' names and the countries they live in.*/
select customerName , country
from dbo.customers

/*2. Retrieve all products with a buyPrice greater than 50*/
select productName , buyPrice
from dbo.products  
where buyPrice > 50

/*3. Display product names ordered by MSRP in descending order.*/
select top 10 productName ,  MSRP
from dbo.products
order by MSRP desc

/*4. Retrieve all customers located in the USA. */
select customerName 
from dbo.customers
where country ='USA'

/*5. Count the number of customers in each country.*/
select country ,count(customerName) as count_customers
from dbo.customers
group by country

/*Level 2: Aggregate Functions*/


/*6. Calculate the total quantity sold for each product.*/
select top 10 P.productName , sum(D.quantityOrdered) as Total_Quantity_Sold
from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode
group by P.productName
order by sum(D.quantityOrdered) desc

/*7. Calculate the total revenue for each product.*/
select top 10 P.productName ,  sum(D.quantityOrdered * D.priceEach) as Total_Revenue
from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode
group by P.productName
order by sum(D.quantityOrdered * D.priceEach) desc

/*8. Calculate the average selling price (priceEach) for each product.*/
select top 10 P.productName , avg(D.priceEach) as AVG_Selling_Price
from 
    dbo.products P Join dbo.orderdetails D
    on
        P.productCode = D.productCode

group by P.productName
order by avg(D.priceEach) desc

/*9. Calculate the total payments made by each customer.*/
select top 10 C.customerName,sum(M.amount) as Total_Payments

from dbo.payments M Join dbo.customers C on M.customerNumber = C.customerNumber

group by C.customerName
order by sum(M.amount) desc

/*10. Count the number of orders for each order status.*/
select status , count(orderNumber) as NO_of_Orders

from dbo.orders

group by status

/*Level 3: JOIN*/


/*11. Display each customer's name along with their order numbers.*/
select C.customerName , O.orderNumber
from dbo.customers C join dbo.orders O on C.customerNumber = O.customerNumber


/*12. Display product names along with their product lines.*/
select productName , productLine
from dbo.products

/*13. Display each customer's name and the name of their assigned sales representative.*/
select 
C.customerName , concat(M.firstName,' ',M.lastName) as Sales_Representative
from 
    dbo.customers C join dbo.employees M on C.salesRepEmployeeNumber = M.employeeNumber


/*14. Display the names of sold products and their total quantities sold.*/
select top 10
P.productName , sum(D.quantityOrdered) as Total_Quantities_Sold
from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode 

group by P.productName 
order by sum(D.quantityOrdered) desc

/*15. Display customer names, order dates, and order statuses.*/
select C.customerName , O.orderDate , O.status
from dbo.customers C join dbo.orders O on C.customerNumber = O.customerNumber

/*16. Calculate total revenue for each country.*/
select top 10  C.country ,sum( D.priceEach * D.quantityOrdered) as revenue

from dbo.orders O
    join dbo.orderdetails D
        on O.orderNumber = D.orderNumber
    join dbo.customers C
        on O.customerNumber = C.customerNumber

group By C.country
order by sum( D.priceEach * D.quantityOrdered) desc

/*17. Calculate total revenue for each city.*/
select top 10 C.city ,sum( D.priceEach * D.quantityOrdered) as revenue

from dbo.orders O
    join dbo.orderdetails D
        on O.orderNumber = D.orderNumber
    join dbo.customers C
        on O.customerNumber = C.customerNumber

group By C.city,C.country
order by sum( D.priceEach * D.quantityOrdered) desc

/*18. Display each product's name and total revenue, ordered from highest to lowest.*/
select top 10 P.productName , sum(D.priceEach * D.quantityOrdered) as revenue

from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode

group by  P.productName
order by revenue desc

/*Level 4: Business Analysis*/


/*19. Identify the top 5 best-selling products based on total quantity sold.*/
select top 5 P.productName ,  sum(D.quantityOrdered) as Total_Quantity_Sold
from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode
group by P.productName
order by sum(D.quantityOrdered)  DESC

/*20. Identify the top 5 countries with the highest total revenue.*/
select top 5 C.country , sum(D.priceEach * D.quantityOrdered) as Revenue
from dbo.orders O 
    join dbo.customers C
        on O.customerNumber = C.customerNumber
    join dbo.orderdetails D
        on O.orderNumber = D.orderNumber
group by C.country 
order by sum(D.priceEach * D.quantityOrdered) DESC

/*21. Identify the top 10 customers based on total purchase value.*/
select top 10 C.customerName , sum(D.quantityOrdered * D.priceEach) as Total_Purchase_Value
from dbo.orders O
    join dbo.customers C on C.customerNumber = O.customerNumber
    join dbo.orderdetails D on D.orderNumber = O.orderNumber
    
group by C.customerName
order by sum(D.quantityOrdered * D.priceEach)  DESC

/*22. Find products that have never been sold.*/
select  P.productName 
from dbo.products P left join dbo.orderdetails D on P.productCode = D.productCode 
WHERE D.productCode IS NULL

/*23. Identify countries with more than 5 customers.*/
select country , count(customerName) as count_customers
from dbo.customers
group by country Having count(customerName) > 5

/*24. Identify the month with the highest total revenue.*/
select top 1 datename(month,O.orderDate) as NameMonth ,
    sum(D.priceEach * D.quantityOrdered) as TotalSales , 
    datename(year,O.orderDate) as Year
from dbo.orderdetails D join dbo.orders O on D.orderNumber = O.orderNumber 
group by datename(month,O.orderDate) , datename(year,O.orderDate)
order by sum(D.priceEach * D.quantityOrdered) desc

/*25. Find products whose total revenue is higher than the average revenue across all products.¶ (Top 10)*/
/*First solution*/
select top 10 Product , TotalRevenue

from (
    select P.productName as Product, 
            sum(O.priceEach * O.quantityOrdered) as TotalRevenue

    from dbo.products P join dbo.orderdetails O 
        on P.productCode = O.productCode

    group by P.productName

)AS ProductSales

where TotalRevenue  > (select avg(TotalRevenue) from (
    select P.productName as Product, 
            sum(O.priceEach * O.quantityOrdered) as TotalRevenue

    from dbo.products P join dbo.orderdetails O 
        on P.productCode = O.productCode

    group by P.productName
)  AS AverageSales)

order by TotalRevenue desc

/*Second solution "The best"*/
with ProductSales as (
    select P.productName as Product, 
            sum(O.priceEach * O.quantityOrdered) as TotalRevenue

    from dbo.products P join dbo.orderdetails O 
        on P.productCode = O.productCode

    group by P.productName
)

select top 10 Product , TotalRevenue

from ProductSales

where TotalRevenue  > (select avg(TotalRevenue) from ProductSales )

order by TotalRevenue desc

/*Level 5: Subqueries & CTEs*/


/*26. Find customers whose total payments are higher than the average payment amount across all customers.*/
with Total_Payment as(
    select C.customerName as Customers , sum(P.amount) as TotalPay
    from dbo.customers C join dbo.payments P on C.customerNumber = P.customerNumber
    group by C.customerNumber , C.customerName
)

select Customers

from Total_Payment

where TotalPay > (
    select avg(TotalPay)
    from Total_Payment
)

/*27. Find products whose MSRP is higher than the average MSRP of all products.*/
select  productName 

from dbo.products


where MSRP > ( 
    select avg (MSRP) as avgMSRP

    from products
)

/*28. Find customers who have never placed an order.*/
/*First Solution*/
select C.customerName

from dbo.customers C left join  dbo.orders O on C.customerNumber = O.customerNumber

where O.customerNumber is null

/*Second Solution*/
select C.customerName

from dbo.customers C 

where not exists(
    select 1
    from orders O
    where C.customerNumber = O.customerNumber
)

/*29. Find employees who supervise at least one other employee.*/
select firstName , reportsTo

from dbo.employees

where  employeeNumber  in (
    select distinct reportsTo as superviser

from dbo.employees
)

/*30. Find products whose total revenue is higher than the average product revenue.*/
with Total_Revenue as (
    select P.productName as Product , sum(D.quantityOrdered * D.priceEach) as Revenue

    from dbo.products P join dbo.orderdetails D on P.productCode = D.productCode

    group By P.productName
    
)
select Product

from Total_Revenue

where Revenue > (
    select avg(Revenue)
    from Total_Revenue
)

