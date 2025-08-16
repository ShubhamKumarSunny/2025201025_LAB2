
DROP PROCEDURE IF EXISTS AddSubscriberIfNotExists ;
DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    IF NOT EXISTS (
        SELECT 1 
        FROM Subscribers 
        WHERE SubscriberName = subName
    ) THEN
        
SET @countID = (SELECT COUNT(*) FROM Subscribers);

SET @newID = @countID + 1;

INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
VALUES (@newID, subName, CURDATE());
SELECT 'New subscriber added:' AS Message, @newID AS SubscriberID, subName AS SubscriberName;

    ELSE
        -- Print message if subscriber already exists
        SELECT 'Subscriber already exists:' AS Message, subName AS SubscriberName;

        
    END IF;
END$$

DELIMITER ;

CALL AddSubscriberIfNotExists('Shubham Sunny');




