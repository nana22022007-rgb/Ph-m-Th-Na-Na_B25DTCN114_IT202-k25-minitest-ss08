DROP DATABASE IF exists BookStoreDB;
CREATE DATABASE BookStoreDB;
USE BookStoreDB;

CREATE TABLE Category(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book(
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT(1),
    publish_date DATE,
    price DECIMAL(15,2),
    category_id INT,
    foreign key (category_id) references Category(category_id)
);

CREATE TABLE BookOrder(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    foreign key (book_id) references Book(book_id),
    order_date DATE DEFAULT(current_date),
    delivery_date DATE 
);

ALTER TABLE Book
ADD author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
MODIFY COLUMN customer_name VARCHAR(200);

-- ALTER TABLE BookOrder
-- MODIFY COLUMN delivery_date DATE CHECK(delivery_date> BookOrder.order_date);

INSERT INTO Category(category_name,description)
VALUES 
	("IT&Tech","Sách lập trình"),
    ("Business","Sách kinh doanh"),
    ("Novel","Tiểu thuyết");
    
INSERT INTO Book(title,status,publish_date,price,category_id,author_name)
values
	("Clean Code",1,"2020-05-10",500000,1,"RobertC.Martin"),
    ("Đắc Nhân Tâm",0,"2018-08-20",150000,2,"DaleCarnegie"),
    ("JavaScript Nâng cao",1,"2023-01-15",350000,1,"Kyle Simpson"),
    ("Nhà Giả Kim",0,"2015-11-25",120000,3,"Paulo Coelho") ;	
    
INSERT INTO BookOrder(order_id,customer_name,book_id,order_date,delivery_date )
VALUES
	(101,"Nguyen Hai Nam",1,"2025-01-10","2025-01-25"),
    (102,"Tran Bao Ngoc",3,"2025-02-05","2025-02-10"),
    (103,"Le Hoang Yen", 4,"2025-03-12", null);
    
UPDATE Book
SET price = price + 50000
WHERE category_id = 1;

UPDATE BookOrder 
SET delivery_date = "2025-12-31"
WHERE delivery_date is null;

DELETE FROM BookOrder
WHERE order_date = "2025-02-01";

SELECT title, author_name, 
	Case 
		When status=1 THEN "Còn Hàng"
        When status=0 THEN "Hết hàng"
	END AS status_name
    FROM Book;
    
SELECT UPPER(title) , (YEAR(NOW())-YEAR(publish_date)) AS book_age
FROM Book;
SELECT k.title, k.price, c.category_name FROM Category as c
INNER join book as k 
ON c.category_id = k.category_id;


SELECT * FROM BOOK
ORDER BY price
LIMIT 2;

SELECT c.category_name,COUNT(b.title) AS count FROM book as b
inner join category as c
on c.category_id = b.category_id
GROUP BY c.category_name 
HAVING count>2;


    




