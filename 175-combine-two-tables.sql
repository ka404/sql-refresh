-- 1. All persons with their address, if any (LEFT JOIN)
SELECT firstName, lastName, city, state
FROM Person p
LEFT JOIN Address a on p.personId = a.personId;

-- 2. Persons with no address record (anti join)
SELECT firstName, lastName, city, state
FROM Person p
LEFT JOIN Address a on p.personId = a.personId
Where a.personId is null; 
