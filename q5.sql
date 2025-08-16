USE mydatabase;

DROP PROCEDURE IF EXISTS ListAllSubscribersWatchHistory;
DELIMITER $$

CREATE PROCEDURE ListAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_subscriber_id INT;
    DECLARE v_subscriber_name VARCHAR(100);

    DECLARE cur_sub CURSOR FOR
        SELECT SubscriberID, SubscriberName
        FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_sub;

    read_loop: LOOP
        FETCH cur_sub INTO v_subscriber_id, v_subscriber_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Optional header so results are grouped clearly in Workbench
        SELECT CONCAT('Subscriber: ', v_subscriber_id, ' - ', v_subscriber_name) AS Info;

        CALL GetWatchHistoryBySubscriber(v_subscriber_id);
    END LOOP;

    CLOSE cur_sub;
END $$
DELIMITER ;


CALL ListAllSubscribersWatchHistory();


