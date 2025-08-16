USE mydatabase;
DROP PROCEDURE IF EXISTS GetWatchHistoryBySubscriber;

DELIMITER $$
CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT) 
BEGIN 
SELECT SubscriberID,Title,WatchTime 
FROM WatchHistory,Shows
WHERE WatchHistory.showId=Shows.showId
      AND WatchHistory.SubscriberID=sub_id;
END $$

DELIMITER ; 


CALL GetWatchHistoryBySubscriber(1);      
