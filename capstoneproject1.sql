CREATE TABLE IF NOT EXISTS Salesman(
  Salesman_id TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  Comission TEXT
);
INSERT INTO Salesman(Salesman_id, name, citu, Comission)
VALUES 
  ("5001", "James Hoog", "New York", "0.15"),
  ("5002", "Nail Knite", "Paris", "0.13"),
  ("5005", "Pit Alex", "London", "0.11")
  ("5006", "Mc Lyon", "parid", "0.14");

  CREATE TABLE IF NOT EXISTS Customer(
    customer_id TEXT,
    cust_name TETXT PRIMARY KEY,
    city TEXT,
    grade TEXT,
    Salesman_id TEXT
);
INSERT INTO Customer(customer_id,cust_name,city,grade,Salesman_id)
VALUES
  ("3002", "nick rimando", "new york", "100", "5001"),
  ("3002", "brad davs", "new york", "200", "5002"),
  ("3003", "grahm zusi", "california", "200", "5002"), 
  ("3008", "julian green", "london", "300", "5003");

  CREATE TABLE IF NOT EXISTS Orders(
    ord_no TEXT PRIMARY KEY, 
    purch_amt TEXT,
    ord_date TEXT,
    customer_id TEXT,
    Salesman_id TEXT
);
INSERT INTO Orders(ord_no, purch_amt, ord_date, custmoer_id,Salesman_id)
VALUES
  ("70001", "150.5", "2012-10-05","3005","5002"),
  ("70002","270.65","2012-09-10","3001","5001"),
  ("70004","110.5","2012-09-17","3009","5007"),
  ("70007","948.5","2012-09-10","3005","5005");

--Queries

--Matching customers and salesman by city
SELECT customer.cust_name, Salesman.name, salesman.city
FROM Customer
JOIN Salesman ON Customer.city = Salesman.city;

--linking custmers to their salesman
SELECT Customer.cust_name, Salesman.name
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id;

-- fetching orders where customer's city does not match salesman's city
SELECT Orders.ord_no, Customer.cust_name, Orders.customer_id, Orders.Salesman_id
FROM Orders 
JOIN Customer on Orders.customer_id = customer.customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
WHERE Customer.city <> Salesman.city;

--fetching all orders with customer's name
SELECT Orders.ord_no, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

--customers with grades
SELECT Customer.cust_name, AS "Customer", Customer.hrade AS "Grade"
FROM Orders
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade IS NOT NULL;

--customers with salesman where comission is between 0.12 and 0.14
SELECT Customer.cust_name AS "Customer",
Customer.city AS "City",
Salesman.commission
FROM Customer 
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id
WHERE Salesman.commission BETWEEN 0.12 AND 0.14;

-- Calculating commission for orders where customer grade is 200 or more
SELECT Orders.ord-no, Customer.cust_name, Salesman.commission AS "Commission%",
Orders.purch_amt * Salesman.commission AS "Commission"
FROM Orders
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade >= 200;

-- orders on a specific date
SELECT *
FROM Customer
JOIN Orders ON Customer.customer_id = Order.customer_id
WHERE Orders.ord_date = '2012-10-05';


