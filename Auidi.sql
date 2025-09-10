Select *from Brands
select *from Customers
select *from Orders
select *from Stores
select *from Models
--müþteri bazlý toplam satýþ adedi
Select C.CustomerName,C.LastName,
sum(O.Quantity) as TotalAmount
from Orders O
join Customers C
on C.CustomerId=O.CustomerId
group by C.CustomerName,C.LastName
order by TotalAmount desc
--magaza bazlý satýþ daðýlýmý
Select S.StoreName,
sum(O.Quantity*M.SalePrice) as TotalAmount
from Orders O
join Stores S
on S.StoreId=O.StoreId
join Models M
on M.ModelId=O.ModelId
group by S.StoreName
ORDER BY TotalAmount DESC
--Bursa'daki maðazada görevli personeller
Select E.EmployeeName,E.EmployeeLastName,S.StoreName
from Employees E
join Stores S
on S.StoreId=E.StoreId
where City='Bursa'
GROUP BY E.EmployeeName,E.EmployeeLastName,S.StoreName
--Busa'daki satýþlarýn toplamtutarý
Select S.StoreName,
sum(O.Quantity*M.SalePrice) as TotalAmount
from Orders O
join Stores S
on O.StoreId=S.StoreId
join Models M
on M.ModelId=O.ModelId
where City='Bursa'
group by S.StoreName
order by TotalAmount desc
--Aylýk satýþ performansý toplam tutar
Select
format(O.OrderDate,'yyyy-MM') as month,
sum(O.Quantity * M.SalePrice) as TotalAmount
from orders O
join Models M
on O.ModelId=M.ModelId
group by format(O.OrderDate,'yyyy-MM')
order by month
--Aylýk Sipariþ Sayýsý adet
SELECT
format(O.Orderdate,'yyyy-MM') as month,
sum(O.Quantity) as SalesQuantity
from Orders O
group by format(O.OrderDate,'yyyy-MM')
order by month
--Tüm ürünlerin stok durumunu görebileceðimiz liste
Select M.ModelName,M.StockQuantity,
case
    when StockQuantity=0 then 'Stok Yok'
	when StockQuantity <10 then 'Stok Az'
	else 'Yeterli Stok'
	end as AudiStokDurumu
	from Models M
	order by AudiStokDurumu asc
34--A/B Testi Karþýlaþtýrma son 30 günde bu maðazalardaki satýþlar Bursa-Ankara 
Select S.StoreName,
count(O.OrderId) as SiparisSayisi,
sum(O.Quantity*M.SalePrice) as TotalAmount
from Orders O
join Stores S on O.StoreId=S.StoreId
join Models M on M.ModelId=O.ModelId
where City in ('Bursa','Ankara') and O.OrderDate >=DATEADD(day,-30,getdate()) 
group by s.StoreName
--12-en çok sipariþ veren müþteriler  
Select C.CustomerName,C.LastName,
count(O.OrderId) as SiparisSayisi
from Orders O
join Customers C On C.CustomerId=O.CustomerId
group by C.CustomerName,C.LastName
order by SiparisSayisi desc
--En yüksek toplam Harcama yapan müþteriler
Select C.CustomerName,C.LastName,
sum(O.Quantity*M.SalePrice) as ToplamHarcama
from Orders O
join Customers C ON C.CustomerId=O.CustomerId
join Models M on M.ModelId=O.ModelId
group by C.CustomerName,C.LastName
order by ToplamHarcama desc
-- müþterinin ilk sipariþ ve son sipariþ arasý geçen gün sayýsý
Select C.CustomerName,C.LastName,
min(O.OrderDate) as ÝlkSiparis,
max(O.OrderDate) as SonSiparis,
datediff(day,min(O.OrderDate),Max(O.OrderDate)) AS GecenGunSayisi
from Orders O
join Customers C on C.CustomerId=O.CustomerId
group by C.CustomerName,C.LastName
order by GecenGunSayisi desc
-- müþterinin ilk sipariþinden bugune kaç gün geçmiþ
Select C.CustomerName,C.LastName,
min(O.OrderDate) as ÝlkSiparis,
DATEDIFF(day,min(O.OrderDate),GETDATE()) as GecenGunSayisi
from Orders O
join Customers C on C.CustomerId=O.CustomerId
group by C.CustomerName,C.LastName
order by GecenGunSayisi desc
--haftanýn hangi günü daha çok sipariþ var
select
DATEPART(weekday,O.OrderDate) as DaysOftheWeek,
count(O.OrderId) as SipariþSayisi
from Orders O
group by DATEPART(weekday,O.OrderDate)
order by DaysOftheWeek








-- Ayný gün içinde birden fazla sipariþ veren müþteriler
SELECT 
   C.CustomerName,C.LastName,
 cast(O.OrderDate as Date) Orderday , 
count(O.OrderId) as orderCount
from Orders O
join Customers C on C.CustomerId=O.CustomerId
group by C.CustomerName,C.LastName,cast(O.OrderDate as Date)
having count(O.OrderId) >1
ORDER BY Orderday,OrderCount
-- Yýlýn ilk çeyreði (Ocak–Mart) satýþ toplamý
select
sum(O.Quantity*M.SalePrice) as TotalAmount
from Orders O
join Models M on M.ModelId=O.ModelId
where MONTH(O.OrderDate) BETWEEN 1 and 3







