-- 5. Write a procedure with a cursor that loops through each subscriber and for each 
-- subscriber GetWatchHistoryBySubscriber() to print their watch history. 

DELIMITER $$

CREATE PROCEDURE SendWatchTimeReports()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subId INT;

    /* Only pick subscribers whose total WatchTime > 0 */
    DECLARE cur CURSOR FOR
        SELECT SubscriberID
        FROM subscribers;
        

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO subId;
        IF done THEN
            LEAVE read_loop;
        END IF;


        CALL GetWatchHistoryBySubscriber(subId);
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;