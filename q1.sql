-- 1. ListAllSubscribers() – Stored procedure that uses a cursor to iterate through all 
-- Subscribers and prints their names. 

 DELIMITER $$
 CREATE PROCEDURE ListAllSubscribers()
 BEGIN
 DECLARE def_flag INT DEFAULT FALSE;
 DECLARE subscriber_name VARCHAR(100);
 
 DECLARE cur CURSOR FOR 
SELECT SubscriberName FROM subscribers ;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET def_flag = TRUE;
 OPEN cur;
 read_loop: LOOP
 FETCH cur INTO subscriber_name;
 IF def_flag THEN LEAVE read_loop;
 END IF;
 
-- Printing the subscriber name
SELECT subscriber_Name AS SubscriberName;

 END LOOP;
 CLOSE cur;
 END $$
 DELIMITER ;
 
 -- CALL ListAllSubscribers();