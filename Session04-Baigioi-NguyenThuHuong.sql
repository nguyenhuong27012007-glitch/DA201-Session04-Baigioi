use companyDB;
ALTER TABLE Employees
ADD COLUMN DepartmentName VARCHAR(100);
UPDATE Employees SET DepartmentName = 'Sales' WHERE EmployeeID = 3;
SELECT DepartmentName AS 'Tên bộ phận',
       COUNT(EmployeeID) AS 'Số lượng nhân viên'
FROM Employees
GROUP BY DepartmentName;
SELECT DepartmentName AS 'Tên bộ phận',
       AVG(Salary) AS 'Lương trung bình'
FROM Employees
GROUP BY DepartmentName;
SELECT DepartmentName AS 'Tên bộ phận',
       AVG(Salary) AS 'Lương trung bình'
FROM Employees
GROUP BY DepartmentName
HAVING AVG(Salary) > 5000;