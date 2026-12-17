drop trigger if exists my_trigger;

create trigger my_trigger
after insert on users
for each row
insert into user_log (user_id, name) values (new.id, new.name);

show triggers;
insert into users (name, email, gender, date_of_birth, salary)
values ('Test User', 'test1@example.com', 'Male', '2000-01-01', 50000);

select * from user_log;




