--132 sys.dm_sql_referencing_entities in SQL Server

USE MAHADEV

--Part 129 - Difference between DateTime and DateTime2 in SQL Server
--Part 130 - Offset fetch next in SQL Server 2012
--Part 131 - Identifying object dependencies in SQL Server

--In this video we will discuss 
--•	How to find object dependencies using the following dynamic management functions
--•	
--o	sys.dm_sql_referencing_entities
--o	sys.dm_sql_referenced_entities
--•	Difference between 
--•	
--o	Referencing entity and Referenced entity
--o	Schema-bound dependency and Non-schema-bound dependency
--This is continuation to Part 131, in which we discussed how to find object dependencies using SQL Server Management Studio. Please watch Part 131 from SQL 
--Server tutorial before proceeding.

--The following example returns all the objects that depend on Employees table.

Select * from sys.dm_sql_referencing_entities('dbo.Employees','Object')

--Difference between referencing entity and referenced entity
--A dependency is created between two objects when one object appears by name inside a SQL statement stored in another object. The object which is appearing 
--inside the SQL expression is known as referenced entity and the object which has the SQL expression is known as a referencing entity.

Create view VwDepartments--REFERENCING ENTITY
as
Select * from Departments--REFERENCED ENTITY
Go

--To get the REFERENCING ENTITIES use SYS.DM_SQL_REFERENCING_ENTITIES dynamic management function

--To get the REFERENCED ENTITIES use SYS.DM_SQL_REFERENCED_ENTITIES dynamic management function

--Now, let us say we have a stored procedure and we want to find the all objects that this stored procedure depends on. This can be very achieved using another 
--dynamic management function, sys.dm_sql_referenced_entities. 

--The following query returns all the referenced entities of the stored procedure sp_GetEmployeesandDepartments

Select * from sys.dm_sql_referenced_entities('dbo.sp_GetEmployeesandDepartments','Object')

--Please note : For both these dynamic management functions to work we need to specify the schema name as well. Without the schema name you may not get any results.

SELECT * FROM SYS.dm_sql_referencing_entities('EMPLOYEES','OBJECT')

--Difference between Schema-bound dependency and Non-schema-bound dependency
--Schema-bound dependency : Schema-bound dependency prevents referenced objects from being dropped or modified as long as the referencing object exists

--Example : A view created with SCHEMABINDING, or a table created with foreign key constraint.



Create table Departments
(
    Id int primary key identity,
    Name nvarchar(50)
)
Go

Select * from Departments

Drop table Departments

Create table Employees
(
    Id int primary key identity,
    Name nvarchar(50),
    Gender nvarchar(10),
    DeptId int foreign key references Departments(Id)
)
Go

Select * from Employees

Drop table Employees

Create procedure sp_GetEmployees
as
Begin
    Select * from Employees
End
Go

DROP PROC sp_GetEmployees

Create view VwDepartments
as
Select * from Departments
Go

DROP VIEW VwDepartments

Create procedure sp_GetEmployeesandDepartments
as
Begin
    Select Employees.Name as EmployeeName,
                   Departments.Name as DepartmentName
    from Employees
    join Departments
    on Employees.DeptId = Departments.Id
End
Go

DROP PROC sp_GetEmployeesandDepartments

Create Function fn_GetEmployeeAndDepartments()
returns table
as
return
Select Employees.Name as EmployeeName,
			Departments.Name as DepartmentName
    from Employees
    join Departments
    on Employees.DeptId = Departments.Id	

Drop Function fn_GetEmployeeAndDepartments

SELECT * FROM SYS.dm_sql_referencing_entities('DBO.EMPLOYEES','OBJECT')

--Non-schema-bound dependency : A non-schema-bound dependency doesn't prevent the referenced object from being dropped or modified.

Create view VmEmployees
as
Select ID,Name,Gender,DeptID from dbo.Employees
Go

Create view VmEmployees
WITH SCHEMABINDING
as
Select ID,Name,Gender,DeptID from dbo.Employees
Go

DROP VIEW VmEmployees