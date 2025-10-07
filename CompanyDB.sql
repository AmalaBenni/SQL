Create database CompanyDB;
use CompanyDB;
create table department (DepId int primary key,DeptName varchar(200) unique not null);

create table employees(EmpId int primary key,EmpName varchar(200),DepId int ,salary decimal(10,2) check (salary>0), foreign key(DepId) references department(DepId));

insert into  department values(2,'HR'),(3,'Finance'),(4,'BDE');
insert into  department values(0,'No Dept');

insert into employees values(9,"Susy",0,56000),(10,"Anu",0,48070);

update employees set salary=47000 where EmpId=2;
delete from employees where EmpId=4;

alter table employees add email varchar(100);
drop table employees;

select * from employees;
select * from employees where salary>40000;

select* from department;
select * from employees order by  EmpName desc;

select * from employees where salary between 30000 and 50000;
select * from employees where EmpName like '%n';

select distinct DeptName from department ;
select * from employees where salary in (30000,56000);
select * from department limit 2;

SELECT * FROM employees order by EmpName desc limit 2;

select * from employees where EmpName like "%n";   /*end with n*/

select * from employees where EmpName like  "%sh%"; /*contains sh*/

select * from employees where EmpName like "_h%"; /*second letter h*/

select  count(EmpName) from employees;
select  count(*) from employees;
select sum(salary) as "total salary" from employees;
select min(salary) as "minimum salary" from employees;
select max(salary) as "maximum salary" from employees;
select avg(salary) as "average salary" from employees;


SELECT DepId, COUNT(EmpName) AS TotalEmployees FROM employees GROUP BY DepId;

SELECT DepId, COUNT(*) AS TotalEmployees FROM employees GROUP BY DepId HAVING COUNT(*) > 2;


select * from employees inner join department on employees.DepId=department.DepId;



select * from employees inner join department using(DepId);
select * from employees left join department using(DepId)WHERE DepId=0;


select e.EmpName ,e.salary,d.DeptName from employees e left join department d on e.DepId=d.DepId;

select e.EmpName,d.DeptName from employees e right join department d on e.DepId=d.DepId; 

ALTER TABLE employees ADD manager_id INT;




drop table manager;

select * from employees;
ALTER TABLE employees
DROP COLUMN manager_id;

update employees set manager_id=6 where EmpId=1;

select e.EmpName as EmployeeName,m.EmpName as ManagerName from employees e inner join employees m on e.manager_id=m.EmpId;




select EmpName ,salary from employees where salary>(select avg(salary)from employees);

select* from employees union select * from department;

create table customer(Cid int primary key auto_increment,Name varchar(100),city varchar(200));
create table supplier(sid int primary key auto_increment,SName varchar(100),city varchar(200));
insert into customer(Name,city) values("Zayn","Ernakulam");
insert into supplier(SName,city) values("Angela","Thrissur");

select* from supplier union select* from customer;
select * from customer;
select city from customer intersect select city from supplier;
select city from customer except select city from supplier;
create index index_customer on customer(Name);
show index from customer;

create index cust_city_index on customer(Name,city);

EXPLAIN SELECT * FROM customer WHERE Name = 'Shamili';
create view selected_view as select Name,city from customer;
select* from selected_view;

create view sensitive_view as select Name,city from customer  where city="Ernakulam";
select* from sensitive_view;

DELIMITER $$
 
CREATE PROCEDURE AddCustomer (
    IN p_name VARCHAR(50),
    IN p_city VARCHAR(50)
)
BEGIN
    INSERT INTO customer (Name, city)
    VALUES (p_name, p_city);
END $$
 
DELIMITER ;

call AddCustomer("Devu","Palakkad");

drop procedure AddCustomer;


DELIMITER //

CREATE FUNCTION GetYearlySalary (
    monthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN monthlySalary * 12;
END //

DELIMITER ;

SELECT GetYearlySalary(3000);

CREATE TABLE accounts (account_id INT PRIMARY KEY,account_name VARCHAR(100),balance DECIMAL(10, 2) NOT NULL CHECK (balance >= 0));

INSERT INTO accounts (account_id, account_name, balance) VALUES(1, 'Aswin', 1000.00),(2, 'Aparna', 500.00),(3, 'Amala', 300.00);

DELIMITER $$

CREATE PROCEDURE transfer_money (
    IN sender_id INT,
    IN receiver_id INT,
    IN amount DECIMAL(10,2)
)
BEGIN
    DECLARE sender_balance DECIMAL(10,2);

 
    START TRANSACTION;

    
    SELECT balance INTO sender_balance
    FROM accounts
    WHERE account_id = sender_id
    FOR UPDATE;

    
    IF sender_balance < amount THEN
        -- Not enough balance, rollback
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient funds.';
    ELSE
  
        UPDATE accounts
        SET balance = balance - amount
        WHERE account_id = sender_id;

       
        UPDATE accounts
        SET balance = balance + amount
        WHERE account_id = receiver_id;

      
        COMMIT;
    END IF;
END$$

DELIMITER ;

CALL transfer_money(1, 2, 100.00);
select * from accounts;


CREATE TABLE StudentCourse (
  StudentID INT,
  StudentName VARCHAR(100),
  Course1 VARCHAR(100),
  Course2 VARCHAR(100),
  Instructor1 VARCHAR(100),
  Instructor2 VARCHAR(100)
);

CREATE TABLE StudentCourse1NF (
  StudentID INT,
  StudentName VARCHAR(100),
  Course VARCHAR(100),
  Instructor VARCHAR(100)
);


INSERT INTO StudentCourse1NF VALUES (101, 'Anu', 'Math', 'Deepak');
INSERT INTO StudentCourse1NF VALUES (101, 'Amala', 'Physics', 'Jaya');
INSERT INTO StudentCourse1NF VALUES (102, 'anu', 'Math', 'Deepak');
INSERT INTO StudentCourse1NF VALUES (102, 'adhi', 'Chemistry', 'Kumar');



CREATE TABLE Student (
  StudentID INT PRIMARY KEY,
  StudentName VARCHAR(100)
);


CREATE TABLE Enrollment (
  StudentID INT,
  Course VARCHAR(100),
  Instructor VARCHAR(100),
  PRIMARY KEY (StudentID, Course)
);


INSERT INTO Student VALUES (101, 'Amala');
INSERT INTO Student VALUES (102, 'anu');

INSERT INTO Enrollment VALUES (101, 'Math', 'Deepak');
INSERT INTO Enrollment VALUES (101, 'Physics', 'Jaya');
INSERT INTO Enrollment VALUES (102, 'Math', 'Deepak');
INSERT INTO Enrollment VALUES (102, 'Chemistry', 'Kumar');






CREATE TABLE CourseInstructor (
  Course VARCHAR(100) PRIMARY KEY,
  Instructor VARCHAR(100)
);


CREATE TABLE Enrollment3NF (
  StudentID INT,
  Course VARCHAR(100),
  PRIMARY KEY (StudentID, Course)
);


INSERT INTO CourseInstructor VALUES ('Math', 'Deepak');
INSERT INTO CourseInstructor VALUES ('Physics', 'Jaya');
INSERT INTO CourseInstructor VALUES ('Chemistry', 'Kumar');
update CourseInstructor set Instructor="Deepak" where course="Math";
INSERT INTO Enrollment3NF VALUES (101, 'Math');
INSERT INTO Enrollment3NF VALUES (101, 'Physics');
INSERT INTO Enrollment3NF VALUES (102, 'Math');
INSERT INTO Enrollment3NF VALUES (102, 'Chemistry');






