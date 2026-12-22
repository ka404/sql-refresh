-- Tweets with content longer than 15 characters
SELECT tweet_id
FROM Tweets
WHERE LEN(content) > 15;
