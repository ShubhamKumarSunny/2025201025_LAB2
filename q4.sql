DROP PROCEDURE IF EXISTS SendWatchTimeReport;
DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE subID INT;

    DECLARE cur_subs CURSOR FOR
        SELECT DISTINCT SubscriberID
        FROM WatchHistory;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_subs;

    read_loop: LOOP
        FETCH cur_subs INTO subID;
        IF done THEN
            LEAVE read_loop;
        END IF;

        CALL GetWatchHistoryBySubscriber(subID);
    END LOOP;

    CLOSE cur_subs;
END$$

DELIMITER ;
call SendWatchTimeReport();
