use employee;

#Function to get the Employee Salary when you give the Emp id as input

delimiter $$
 create function Employeesalary(emp_id INT)
 returns float
 deterministic
 begin
  declare emp_salary float;
  select salary into emp_salary from employee where id = emp_id;
  return emp_salary;
  end $$
  
  delimiter ;
  
  #Function to get the Emp Role based on salary using IF condition
  
delimiter //
  create function Rolebysalary(emp_salary float)
  returns varchar (30)
  deterministic
  begin
  declare emp_role varchar(30);
  if emp_salary = 32000 or emp_salary = 20000 then
  set emp_role = 'HR';
  elseif emp_salary = 15000 or emp_salary = 25000 then
  set emp_role = 'Sales';
  else
  set emp_role = 'Unknown Role';
  end if;
  return emp_role;
end //

delimiter ;
