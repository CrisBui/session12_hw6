DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC
);

INSERT INTO accounts (account_name, balance) VALUES
('Nguyễn Văn A', 2000.00),
('Trần Thị B', 1000.00);

-- 1
BEGIN;

UPDATE accounts 
SET balance = balance - 500.00 
WHERE account_name = 'Nguyễn Văn A' AND balance >= 500.00;

UPDATE accounts 
SET balance = balance + 500.00 
WHERE account_name = 'Trần Thị B';

COMMIT;

SELECT * FROM accounts;

-- 2
BEGIN;

UPDATE accounts 
SET balance = balance - 3000.00 
WHERE account_name = 'Nguyễn Văn A' AND balance >= 3000.00;

UPDATE accounts 
SET balance = balance + 3000.00 
WHERE account_name = 'Trần Thị B';

ROLLBACK;

SELECT * FROM accounts;
