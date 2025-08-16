git repository link-



FOR Q1-

I.Create and Select Database named mydatabase.
II.Drop Old Procedure (If Any)
III.Create Stored Procedure
    What the Procedure Does?
    *Declares a cursor to fetch SubscriberName from Subscribers.
    *Creates a temporary table TempSubscribers to hold names.
    *Loops through the cursor and inserts each name into the temporary table.
    *Finally, selects all names from TempSubscribers in a single result set.
IV.Run the Procedure
V.Expected Output
The result will show all subscriber names in a single table format.

FOR Q2-

I.Select Database
II.Make sure the following tables exist:
Shows: contains showId (primary key) and Title columns.
WatchHistory: contains SubscriberID, showId, and WatchTime.
III.Drop Old Procedure (If Any)
IV.Create the Stored Procedure
The procedure accepts Subscriber ID as input and returns the watch history of that subscriber.
   *What the Procedure Does?
   *Takes a subscriber ID as input (IN sub_id).
   *Joins WatchHistory and Shows tables to fetch Title and WatchTime.
   *Displays all the shows watched by the given subscriber.
VI.Run the Procedure
Execute it with a valid subscriber ID:
CALL GetWatchHistoryBySubscriber(1);
VII.Expected Output
The result will list the SubscriberID, Title of the show, and WatchTime for the given subscriber.

FOR Q3-

I.Select the Database
II.Drop Old Procedure (If Exists)
III.Create the Stored Procedure
   *This procedure checks if the subscriber name exists.
   *If NOT exists, it inserts a new subscriber with:
    SubscriberID = count of current subscribers + 1
    SubscriptionDate = current date (CURDATE())
    If exists, it shows a message instead.
IV.Run the Procedure
Call the procedure with the subscriber name we want to add:
CALL AddSubscriberIfNotExists('Shubham Sunny');
V.Expected Output
If the subscriber is new:
Message                   SubscriberID   SubscriberName
New subscriber added:     3             Shubham Sunny
If the subscriber already exists:
Message                        SubscriberName
Subscriber already exists:     Shubham Sunny

FOR Q4-

I.Select the database:
II.To ensure the procedure GetWatchHistoryBySubscriber() is already created because this new procedure depends on it.
III.CREATE PROCEDURE SendWatchTimeReport()
IV.Call the procedure:
CALL SendWatchTimeReport();
V.Check the output:
VI.The procedure will print watch history for each subscriber one after another.
VII.Type of Implementation:
This uses cursors for looping through subscriber IDs.
It calls another stored procedure inside the loop for modularity.

FOR Q5-

I.Select the database:
USE mydatabase;
II.Ensure GetWatchHistoryBySubscriber() is already created, as this procedure uses it.
III.CREATE PROCEDURE ListAllSubscribersWatchHistory()
IV.Run the procedure:
CALL ListAllSubscribersWatchHistory();
V.What this procedure does?
 *Uses a cursor to iterate through all records in the Subscribers table.
 *Displays each subscriber’s details (SubscriberID and SubscriberName).
 *Calls GetWatchHistoryBySubscriber() for each subscriber to display their watch history.
 *Groups results clearly by adding an Info header for readability.
VIOutput: The procedure prints subscriber details followed by their watch history, subscriber by subscriber.