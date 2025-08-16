USE mydatabase;
DROP PROCEDURE IF EXISTS ListAllSubscribers;
DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_subscribername VARCHAR(100);
        DECLARE cursor_subscribers CURSOR FOR
        SELECT SubscriberName FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS TempSubscribers (
        SubscriberName VARCHAR(100)
    );

    TRUNCATE TABLE TempSubscribers;

OPEN cursor_subscribers;

    subscriber_loop: LOOP
        FETCH cursor_subscribers INTO v_subscribername;
        IF done THEN
            LEAVE subscriber_loop;
        END IF;

        INSERT INTO TempSubscribers VALUES (v_subscribername);
    END LOOP;

    CLOSE cursor_subscribers;
    SELECT * FROM TempSubscribers;

END $$
DELIMITER ;

CALL ListAllSubscribers();





           

