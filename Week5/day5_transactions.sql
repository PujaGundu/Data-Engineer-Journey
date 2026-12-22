-- Week 5 Day 5: Transactions
-- Transaction: all steps succeed together or all cancel together.
-- BEGIN = start, COMMIT = save, ROLLBACK = cancel.
-- ACID: Atomicity, Consistency, Isolation, Durability.

DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    name TEXT,
    balance INT
);

INSERT INTO accounts VALUES
(1, 'Puja', 1000),
(2, 'Ravi', 500);

-- ROLLBACK demo
BEGIN;
UPDATE accounts SET balance = balance - 200 WHERE name = 'Puja';
SELECT * FROM accounts;
ROLLBACK;
SELECT * FROM accounts;

-- COMMIT demo
BEGIN;
UPDATE accounts SET balance = balance - 200 WHERE name = 'Puja';
UPDATE accounts SET balance = balance + 200 WHERE name = 'Ravi';
COMMIT;
SELECT * FROM accounts;