-- NGO Donation Tracking System (MySQL)
-- Author: Gayatri Patil
-- Run:  mysql -u root -p < ngo_donation_tracking.sql

DROP DATABASE IF EXISTS ngo_donation_db;
CREATE DATABASE ngo_donation_db;
USE ngo_donation_db;

CREATE TABLE ngos (
    ngo_id      INT PRIMARY KEY AUTO_INCREMENT,
    ngo_name    VARCHAR(100) NOT NULL UNIQUE,
    city        VARCHAR(50),
    focus_area  VARCHAR(50)
);

CREATE TABLE donors (
    donor_id    INT PRIMARY KEY AUTO_INCREMENT,
    donor_name  VARCHAR(100) NOT NULL,
    donor_type  VARCHAR(20) NOT NULL CHECK (donor_type IN ('Individual','Corporate')),
    city        VARCHAR(50)
);

CREATE TABLE projects (
    project_id    INT PRIMARY KEY AUTO_INCREMENT,
    ngo_id        INT NOT NULL,
    project_name  VARCHAR(100) NOT NULL,
    budget        DECIMAL(12,2) NOT NULL CHECK (budget > 0),
    start_date    DATE,
    status        VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (ngo_id) REFERENCES ngos(ngo_id)
);

CREATE TABLE donations (
    donation_id    INT PRIMARY KEY AUTO_INCREMENT,
    donor_id       INT NOT NULL,
    project_id     INT NOT NULL,
    amount         DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    donation_date  DATE NOT NULL,
    payment_mode   VARCHAR(20),
    FOREIGN KEY (donor_id)   REFERENCES donors(donor_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE expenses (
    expense_id    INT PRIMARY KEY AUTO_INCREMENT,
    project_id    INT NOT NULL,
    category      VARCHAR(50) NOT NULL,
    amount        DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    expense_date  DATE NOT NULL,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE INDEX idx_donations_donor   ON donations(donor_id);
CREATE INDEX idx_donations_project ON donations(project_id);
CREATE INDEX idx_expenses_project  ON expenses(project_id);

-- ---------- SAMPLE DATA ----------
INSERT INTO ngos (ngo_name, city, focus_area) VALUES
  ('Asha Foundation','Pune','Education'),
  ('Jeevan Care Trust','Mumbai','Healthcare'),
  ('Green Earth Society','Nashik','Environment'),
  ('Nari Shakti Mandal','Pune','Women Empowerment'),
  ('Annadan Seva','Nagpur','Food Security');

INSERT INTO donors (donor_name, donor_type, city) VALUES
  ('Rahul Sharma','Individual','Pune'),
  ('Priya Deshmukh','Individual','Mumbai'),
  ('Infosys Foundation','Corporate','Bengaluru'),
  ('Tata Trusts','Corporate','Mumbai'),
  ('Amit Kulkarni','Individual','Nashik'),
  ('Sneha Joshi','Individual','Pune'),
  ('Bajaj CSR','Corporate','Pune'),
  ('Vikram Patil','Individual','Nagpur'),
  ('Neha Gupta','Individual','Delhi'),
  ('Mahindra CSR','Corporate','Mumbai');

INSERT INTO projects (ngo_id, project_name, budget, start_date, status) VALUES
  (1,'Rural School Kits',300000,'2026-01-10','Active'),
  (1,'Digital Classroom',450000,'2026-02-01','Active'),
  (2,'Mobile Health Camp',400000,'2026-01-20','Active'),
  (2,'Eye Care Drive',200000,'2026-03-05','Completed'),
  (3,'Tree Plantation',250000,'2026-02-15','Active'),
  (4,'Skill Training Centre',350000,'2026-01-25','Active'),
  (4,'Self Help Group Loans',150000,'2026-04-01','Completed'),
  (5,'Community Kitchen',300000,'2026-03-10','Active');

INSERT INTO donations (donor_id, project_id, amount, donation_date, payment_mode) VALUES
  (2,6,15000,'2026-01-04','UPI'),
  (3,2,25000,'2026-01-07','Card'),
  (5,7,5000,'2026-01-15','Card'),
  (7,7,25000,'2026-02-16','Cheque'),
  (2,4,5000,'2026-02-18','UPI'),
  (7,1,75000,'2026-02-25','Card'),
  (6,7,2000,'2026-03-03','Bank Transfer'),
  (4,1,50000,'2026-03-10','Cheque'),
  (3,4,75000,'2026-04-01','Cheque'),
  (4,3,75000,'2026-04-03','Card'),
  (1,4,1000,'2026-04-15','Bank Transfer'),
  (10,1,50000,'2026-04-16','Cheque'),
  (10,3,15000,'2026-05-01','Bank Transfer'),
  (3,2,50000,'2026-05-18','Bank Transfer'),
  (2,7,2000,'2026-06-05','Cheque'),
  (1,2,10000,'2026-07-03','Bank Transfer'),
  (2,3,10000,'2026-07-18','Card'),
  (3,4,25000,'2026-07-28','Cheque'),
  (9,8,5000,'2026-08-10','UPI'),
  (6,8,15000,'2026-08-12','Card'),
  (6,6,15000,'2026-08-19','Cheque'),
  (2,2,5000,'2026-08-23','UPI'),
  (3,7,100000,'2026-09-09','Cheque'),
  (9,2,5000,'2026-10-02','Bank Transfer'),
  (2,7,1000,'2026-10-04','Bank Transfer'),
  (7,6,50000,'2026-10-11','Bank Transfer'),
  (10,1,50000,'2026-10-13','UPI'),
  (6,3,10000,'2026-11-02','UPI'),
  (9,1,10000,'2026-11-26','Cheque'),
  (1,5,15000,'2026-11-27','Cheque');

INSERT INTO expenses (project_id, category, amount, expense_date) VALUES
  (1,'Administration',40000,'2026-10-04'),
  (1,'Transport',120000,'2026-02-03'),
  (1,'Salaries',120000,'2026-08-05'),
  (2,'Transport',60000,'2026-11-12'),
  (2,'Events',20000,'2026-03-28'),
  (2,'Events',90000,'2026-09-16'),
  (3,'Transport',20000,'2026-04-04'),
  (3,'Transport',60000,'2026-09-27'),
  (3,'Salaries',120000,'2026-02-07'),
  (4,'Administration',60000,'2026-04-23'),
  (4,'Administration',20000,'2026-10-10'),
  (4,'Materials',60000,'2026-10-12'),
  (5,'Salaries',60000,'2026-05-18'),
  (5,'Administration',120000,'2026-07-21'),
  (5,'Salaries',120000,'2026-05-26'),
  (6,'Salaries',90000,'2026-05-07'),
  (6,'Administration',90000,'2026-07-24'),
  (6,'Materials',20000,'2026-06-16'),
  (7,'Transport',40000,'2026-11-12'),
  (7,'Events',60000,'2026-07-03'),
  (7,'Salaries',20000,'2026-05-16'),
  (8,'Salaries',60000,'2026-05-16'),
  (8,'Administration',120000,'2026-02-16'),
  (8,'Transport',20000,'2026-03-13'),
  (4,'Materials',180000,'2026-06-10'),
  (4,'Salaries',90000,'2026-07-10');

-- ---------- ANALYSIS QUERIES ----------

-- 1. Total donations received per NGO
SELECT n.ngo_name,
       COUNT(d.donation_id) AS total_donations,
       SUM(d.amount)        AS total_amount
FROM ngos n
JOIN projects p  ON p.ngo_id = n.ngo_id
JOIN donations d ON d.project_id = p.project_id
GROUP BY n.ngo_name
ORDER BY total_amount DESC;

-- 2. Top 5 donors by total contribution
SELECT dn.donor_name, dn.donor_type, SUM(d.amount) AS total_donated
FROM donors dn
JOIN donations d ON d.donor_id = dn.donor_id
GROUP BY dn.donor_id, dn.donor_name, dn.donor_type
ORDER BY total_donated DESC
LIMIT 5;

-- 3. Monthly donation trend
SELECT DATE_FORMAT(donation_date, '%Y-%m') AS month,
       COUNT(*)    AS donations,
       SUM(amount) AS total_amount
FROM donations
GROUP BY DATE_FORMAT(donation_date, '%Y-%m')
ORDER BY month;

-- 4. Funds raised vs budget (funding gap) per project
SELECT p.project_name,
       p.budget,
       COALESCE(SUM(d.amount), 0)            AS funds_raised,
       p.budget - COALESCE(SUM(d.amount), 0) AS funding_gap
FROM projects p
LEFT JOIN donations d ON d.project_id = p.project_id
GROUP BY p.project_id, p.project_name, p.budget
ORDER BY funding_gap DESC;

-- 5. Projects where expenses exceed budget
SELECT p.project_name, p.budget, SUM(e.amount) AS total_expenses
FROM projects p
JOIN expenses e ON e.project_id = p.project_id
GROUP BY p.project_id, p.project_name, p.budget
HAVING SUM(e.amount) > p.budget;

-- 6. Repeat donors (donated more than once)
SELECT dn.donor_name, COUNT(*) AS times_donated, SUM(d.amount) AS total_donated
FROM donors dn
JOIN donations d ON d.donor_id = dn.donor_id
GROUP BY dn.donor_id, dn.donor_name
HAVING COUNT(*) > 1
ORDER BY times_donated DESC;

-- 7. Share of donations by payment mode (%)
SELECT payment_mode,
       SUM(amount) AS total_amount,
       ROUND(100 * SUM(amount) / (SELECT SUM(amount) FROM donations), 2) AS percent_share
FROM donations
GROUP BY payment_mode
ORDER BY total_amount DESC;

-- 8. Projects with no donations yet (LEFT JOIN + NULL check)
SELECT p.project_name, p.status
FROM projects p
LEFT JOIN donations d ON d.project_id = p.project_id
WHERE d.donation_id IS NULL;

-- 9. Individual vs Corporate contribution
SELECT dn.donor_type, COUNT(d.donation_id) AS donations, SUM(d.amount) AS total_amount
FROM donors dn
JOIN donations d ON d.donor_id = dn.donor_id
GROUP BY dn.donor_type;

-- 10. Expenses by category for each NGO
SELECT n.ngo_name, e.category, SUM(e.amount) AS total_spent
FROM expenses e
JOIN projects p ON p.project_id = e.project_id
JOIN ngos n     ON n.ngo_id = p.ngo_id
GROUP BY n.ngo_name, e.category
ORDER BY n.ngo_name, total_spent DESC;

-- 11. Rank donors within each donor type (window function)
SELECT donor_type, donor_name, total_donated,
       RANK() OVER (PARTITION BY donor_type ORDER BY total_donated DESC) AS rank_in_type
FROM (
    SELECT dn.donor_type, dn.donor_name, SUM(d.amount) AS total_donated
    FROM donors dn
    JOIN donations d ON d.donor_id = dn.donor_id
    GROUP BY dn.donor_id, dn.donor_type, dn.donor_name
) t;

-- 12. Running total of donations over time (window function)
SELECT donation_date, amount,
       SUM(amount) OVER (ORDER BY donation_date, donation_id) AS running_total
FROM donations;

-- 13. Project funding summary VIEW (reusable report)
CREATE OR REPLACE VIEW project_funding_summary AS
SELECT p.project_id, p.project_name, n.ngo_name, p.budget,
       COALESCE(f.raised, 0) AS funds_raised,
       COALESCE(x.spent, 0)  AS funds_spent,
       COALESCE(f.raised, 0) - COALESCE(x.spent, 0) AS balance
FROM projects p
JOIN ngos n ON n.ngo_id = p.ngo_id
LEFT JOIN (SELECT project_id, SUM(amount) AS raised FROM donations GROUP BY project_id) f ON f.project_id = p.project_id
LEFT JOIN (SELECT project_id, SUM(amount) AS spent  FROM expenses  GROUP BY project_id) x ON x.project_id = p.project_id;

SELECT * FROM project_funding_summary;
