-- 2. Write a procedure GetWatchHistoryBySubscriber(IN sub_id INT) that returns all 
-- shows watched by the subscriber along with watch time. 


 
 DELIMITER $$
 CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
 BEGIN
 SELECT s.Title, wh.WatchTime
 FROM WatchHistory wh INNER JOIN Shows s ON wh.ShowID = s.ShowID
    WHERE 
        wh.SubscriberID = sub_id;
 END $$
 DELIMITER ; 
 -- CALL GetWatchHistoryBySubscriber(2);
 
 
 