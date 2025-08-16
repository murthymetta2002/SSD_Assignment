-- 3. AddSubscriberIfNotExists(IN subName VARCHAR(100)) – Adds a new subscriber 
-- into the Subscribers table, checking if the subscriber name already exists.

DELIMITER $$
CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100)) 
BEGIN
    DECLARE upcoming INT;

    IF NOT EXISTS (SELECT * FROM Subscribers WHERE SubscriberName = subName ) 
    THEN
        SELECT IFNULL(MAX(SubscriberID), 0) + 1 INTO upcoming FROM Subscribers;
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES (upcoming, subName, CURDATE());
    END IF;
END$$
DELIMITER ;

-- CALL AddSubscriberIfNotExists('Jimmy Fallon');


