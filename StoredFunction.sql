use function_practice;
CREATE TABLE staff (
    name       VARCHAR(20),
    department VARCHAR(20),
    salary     INT
);

INSERT INTO staff VALUES
    ('Aarav',  'IT', 90000),
    ('Bina',   'IT', 70000),
    ('Chirag', 'IT', 70000),
    ('Dipa',   'IT', 50000),
    ('Elina',  'HR', 60000),
    ('Firoj',  'HR', 45000),
    ('Gita',   'HR', 40000);

-- 1.Simple stored Function 
create function get_bonus(p_salary INT)
returns int
deterministic 
BEGIN 
	return p_salary*0.10;
end 

select name,salary,get_bonus(salary) as bonus
from staff 
order by name;

-- 2. IF/ Else 
create function salary_level (p_salary int)
returns varchar(10)
deterministic
BEGIN
	if p_salary>=70000 then return 'HIGH';
    elseif p_salary>=50000 then return 'MEDIUM';
    else return 'LOW';
end if;
END

select name,salary,salary_level(salary) as level
from staff s 
order by name;

-- 3. Table reading
Create Function dept_average(p_department varchar(20))
returns INT
reads sql data
begin
	declare v_average int;
	select round (avg(salary)) into v_average
	from staff
	where department = p_department;
	return v_average;
end

select dept_average('IT') as it_average, dept_average('HR') as hr_average;

-- 4. we also able to use in Where clause
select name,department, salary
from staff
where salary>dept_average(department)
order by name;
