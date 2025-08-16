-- 4. Make a procedure SendWatchTimeReport() which internally calls 
-- GetWatchHistoryBySubscriber() for all subscribers, but only if they have watched 
-- something. 

DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subId INT;

    /* Only pick subscribers whose total WatchTime > 0 */
    DECLARE cur CURSOR FOR
        SELECT wh.SubscriberID
        FROM WatchHistory wh
        GROUP BY wh.SubscriberID
        HAVING COALESCE(SUM(wh.WatchTime), 0) > 0;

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

 