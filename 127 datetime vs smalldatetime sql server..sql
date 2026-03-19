--127 datetime vs smalldatetime sql server.

--127 Difference between DateTime and SmallDateTime in SQL Server

--In this video we will discuss the difference between DateTime and SmallDateTime in SQL Server
--The following table summarizes the differences

--Attribute--SmallDateTime--DateTime
--Date Range--January 1, 1900, through June 6, 2079----January 1, 1753, through December 31, 9999
--Time Range--00:00:00 through 23:59:59--00:00:00 through 23:59:59.997
--Accuracy--1 Minute--3.33 Milli-seconds
--Size--4 Byte--8 Bytes
--Default value--1900-01-01 00:00:00--1900-01-01 00:00:00



--The range for SmallDateTime is January 1, 1900, through June 6, 2079. A value outside of this range, is not allowed.

--The following 2 queries have values outside of the range of SmallDateTime data type.


Create table Employees
(
 [SmallDateTime] SmallDateTime,
 [DateTime] DateTime
)
Go

SELECT * FROM Employees

DROP TABLE Employees

--Smalldatetime - January 1, 1900 to June 6, 2079
Insert into Employees ([SmallDateTime]) values ('01/01/1899')
Insert into Employees ([SmallDateTime]) values ('06/06/2080')

--Values with 29.998 seconds or lower are rounded down
--SmallDateTime - Time rounded to 12:35
Insert into Employees ([SmallDateTime]) values ('01/01/1995 12:35:29:998')


--Values with 29.999 seconds or higher are rounded up
--SmallDateTime - Time rounded to 12:36
Insert into Employees ([SmallDateTime]) values ('01/01/1995 12:35:29:999')

SELECT * FROM Employees

TRUNCATE TABLE EMPLOYEES

DROP TABLE Employees

-----------------------------------------------------

--Values are ronded to increments of .000, .003, or .007 seconds
--DateTime - Time rounded to 01/01/99 23:59:59:990
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:990')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:991')

SELECT * FROM Employees

TRUNCATE TABLE EMPLOYEES

DROP TABLE Employees

-----------------------------------------------------
--DateTime - Time rounded to 01/01/99 23:59:59:993
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:992')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:993')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:994')

SELECT * FROM Employees

TRUNCATE TABLE EMPLOYEES

DROP TABLE Employees

-------------------------------------------------------------------------

--DateTime - Time rounded to 01/01/99 23:59:59:997
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:995')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:996')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:997')
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:998')

SELECT * FROM Employees

TRUNCATE TABLE EMPLOYEES

DROP TABLE Employees

------------------------------------------------------------------------

--DateTime - Time rounded to 01/01/99 23:59:59:999
Insert into Employees ([DateTime]) values ('01/01/1995 23:59:59:999')

SELECT * FROM Employees

TRUNCATE TABLE EMPLOYEES

DROP TABLE Employees

--Datetime - January 1, 1753 to Dec 31, 9999
Insert into Employees ([DateTime]) values ('01/01/1752')

--When executed, the above queries fail with the following error
--The conversion of a varchar data type to a smalldatetime data type resulted in an out-of-range value

--The range for DateTime is January 1, 1753, through December 31, 9999. A value outside of this range, is not allowed.

--The following query has a value outside of the range of DateTime data type.

Insert into Employees ([DateTime]) values ('01/01/1752')

--When executed, the above query fails with the following error
--The conversion of a varchar data type to a datetime data type resulted in an 

------------------------------------------------------------------------------------------

--datetime vs smalldatetime sql server

--In this video we will discuss the difference between DateTime and SmallDateTime in SQL Server


--Attribute--SmallDateTime--DateTime
--Date Range--January 1, 1900, through June 6, 2079--January 1, 1753, through December 31, 9999
--Time Range--00:00:00 through 23:59:59.997--00:00:00 through 23:59:59
--Accuracy--1 Minute--3.33 Milli-seconds
--Size--4 Bytes--8 Bytes
--Default value--1900-01-01 00:00:00--1900-01-01 00:00:00

--Link for all dot net and sql server video tutorial playlists
--https://www.youtube.com/user/kudvenka...

--Link for slides, code samples and text version of the video
--http://csharp-video-tutorials.blogspo...
