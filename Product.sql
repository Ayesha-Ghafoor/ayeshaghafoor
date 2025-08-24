CREATE TABLE OrderDetails (
    DetailID NUMBER(5) PRIMARY KEY,
    OrderID NUMBER(5),
    BookID NUMBER(5),
    Quantity NUMBER(3),
    Price NUMBER(6,2)
);
INSERT INTO OrderDetails(DetailID, OrderID, BookID, Quantity, Price) 
VALUES (301, 201, 101, 1, 500.00);

INSERT INTO OrderDetails(DetailID, OrderID, BookID, Quantity, Price) 
VALUES (302, 201, 102, 1, 750.00);

INSERT INTO OrderDetails(DetailID, OrderID, BookID, Quantity, Price) 
VALUES (303, 202, 102, 1, 750.00);

INSERT INTO OrderDetails(DetailID, OrderID, BookID, Quantity, Price) 
VALUES (304, 203, 103, 1, 1200.00);

INSERT INTO OrderDetails(DetailID, OrderID, BookID, Quantity, Price) 
VALUES (305, 203, 104, 1, 500.00);

ALTER TABLE OrderDetails
RENAME COLUMN BookID TO IDNum;

ALTER TABLE OrderDetails
RENAME TO Product;

SELECT OrderID FROM Product ORDER BY OrderID DESC;

DROP TABLE Product;
FLASHBACK TABLE Product TO BEFORE DROP;
SELECT * FROM OrderDetails