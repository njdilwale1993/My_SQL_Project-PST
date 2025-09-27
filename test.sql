
use practis;
create table user_table (user_id int,email varchar(25));

select*from user_table;

insert into user_table (user_id,email)
value (7,"ganesgh55465@gmail.com"),
 (8,"ganesgh55465@gmail.com"),
(9,"ganesgh55465@gmail.com"),
(10,"ganesgh55465@gmail.com");


update user_table 
SET email = CASE user_id
    WHEN 8 THEN 'anita123@gmail.com' 
END
WHERE user_id IN (1);
