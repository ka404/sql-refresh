-- Employees with a bonus under 1000 or no bonus (LEFT JOIN, NULL handling)
SELECT e.name,
       b.bonus
       FROM Employee AS e
LEFT JOIN Bonus AS b
    ON e.empId = b.empId
WHERE b.bonus < 1000
   OR b.bonus IS NULL;
