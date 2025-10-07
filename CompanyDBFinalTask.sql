CREATE DATABASE CompanyDBFinal;
use CompanyDBFinal;

create table department(deptid int primary key,deptname varchar(100)unique)	;
create table employee(empid int primary key ,empname varchar(100),salary decimal(10,2),deptid int,foreign key (deptid) references department(deptid));

insert into department values(1,"HR"),(2,"IT"),(3,"Finance"),(4,"Marketing"),(5,"Designing");
insert into employee values(101, 'Amala', 70000, 1),(102, 'Dev', 55000, 2),(103, 'Aswin', 60000, 3),(104, 'Nazrin', 48000, 1),(105, 'Raiha', 52000, 2),(106, 'Ruksana', 75000, 3),(107, 'Leah', 47000, 4),(108, 'Roshan', 51000, 5),(109, 'Jincy', 67000, 3),(110, 'Emil', 45000, 1);

update employee set salary=56000 where empid=101;

delete from employee where empid=110;

select * from employee where deptid=1;

select * from employee where salary>50000;

select * from employee where empname like 'A%';

select * from employee  order by salary desc limit 3;

select deptid ,count(*) as employeecount from employee group by deptid;

select deptid,avg(salary) as employeesalary from employee group by deptid;

select deptid ,count(*) as employeecount from employee group by deptid having count(*)>2;

select e.empid,e.empname,e.salary,d.deptname from employee e inner join department d ON e.deptid = d.deptid;

select e.empid,e.empname,e.salary,d.deptname,d.deptid from employee e left join department d ON e.deptid = d.deptid;

select* from employee where salary >(select avg(salary) from employee);

select * from employee where deptid=1 union select * from employee where deptid=2;

select * from employee where deptid=1 intersect select * from employee where deptid=2;

SELECT empname
FROM employee
WHERE deptid = 1
  AND empname IN (
      SELECT empname
      FROM Employee
      WHERE deptid = 2
  );

create index ind_sal on employee(salary);
show indexes from employee;

create view HighSalary as select empname,salary,deptid from employee where salary >60000;
select * from HighSalary;

DELIMITER //

create procedure GetEmployeesByDepartment(in depid int)
begin
    select * from employee
    where deptid = depid;
end //

DELIMITER ;
call GetEmployeesByDepartment(2);
DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;


DELIMITER //

CREATE FUNCTION CalculateYearlySalary(emp_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE yearly_salary DECIMAL(10,2);
    SELECT salary * 12 INTO yearly_salary
    FROM employee
    WHERE empid = emp_id;
    RETURN yearly_salary;
END //

DELIMITER ;
SELECT EmpName, CalculateYearlySalary(EmpID) AS YearlySalary FROM Employee;

start transaction;
update employee set salary = salary - 500 where empid =101;
update employee set salary = salary + 5000 where empid =104;
commit;
rollback;

select * from employee;
select empid, empname, salary from employee where empid = 101;

select empid, empname, salary from employee where empid = 104;


select empname, salary, row_number() over (order by salary desc) as SalaryRank from employee;
create table SalaryLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    EmpID INT,
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

create trigger LogSalaryUpdate
before update on employee
for each row
begin
    if old.salary <> new.salary then
        insert into SalaryLog (empid, OldSalary, NewSalary)
        values (OLD.empid, OLD.salary, NEW.salary);
    end if;
end //

DELIMITER ;

update employee set salary = salary + 2000 where empid = 101;
select * from SalaryLog;




