*** s102s02 ***;

proc sql; 
select Employee_ID, Employee_Gender, Marital_Status,
       Salary, Salary/3 as Tax
   from orion.employee_payroll;
quit;

*** s102s06 ***;

proc sql; 
select Employee_ID, Recipients,  
       sum(Qtr1,Qtr2,Qtr3,Qtr4) as Total
   from orion.employee_donations
   where calculated Total>90;    
quit;
*** s104s02 ***;
libname orion 'U:\courses\SQ1\sq1 18mar2015\sq1 course data';
proc sql;
title 'Total Quantities Sold by Product ID and Name';
select p.Product_ID,
       Product_Name,
	   sum(Quantity) 'Total Sold'
   from orion.product_dim as p,
        orion.order_fact as o
   where p.Product_ID = o.Product_ID and Order_Date>='01Jan2010'd
   group by p.Product_ID, Product_Name
   order by 3 desc, Product_Name;
quit;
title;
