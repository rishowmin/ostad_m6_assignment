/* A */
SELECT DISTINCT salary FROM employee
ORDER BY salary ASC LIMIT 1 OFFSET 2;



/* B */
SELECT MIN(salary) AS second_lowest_salary FROM employee
WHERE salary > (SELECT MIN(salary) FROM employee);



/* C */
SELECT OPEN_BRANCH_ID, AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account WHERE STATUS = 'active'
GROUP BY OPEN_BRANCH_ID HAVING AVG(PENDING_BALANCE) < 4300;



/* D */
SELECT * FROM account ORDER BY ACCOUNT_ID LIMIT 10 OFFSET 20;



/* E */
SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches FROM account;
