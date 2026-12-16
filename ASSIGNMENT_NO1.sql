#1
CREATE DATABASE mern_web_db;
SHOW DATABASES;
USE mern_web_db;

CREATE TABLE department(department_id INT PRIMARY KEY AUTO_INCREMENT, department_name VARCHAR(50) UNIQUE NOT NULL, location VARCHAR(20) NOT NULL);

CREATE TABLE users(id INT PRIMARY KEY AUTO_INCREMENT, first_name VARCHAR(50) NOT NULL, last_name VARCHAR(50) NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, phone VARCHAR(50) UNIQUE, city VARCHAR(50) NOT NULL, role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF' , is_active BOOLEAN DEFAULT TRUE, department_id INT REFERENCES department(department_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

#2
INSERT INTO department(department_id, department_name, location) VALUES (1,'IT','PUNE');
INSERT INTO department(department_id, department_name, location) VALUES (2,'HR','PUNE');
INSERT INTO department(department_id, department_name, location) VALUES (3,'Finance','PUNE');
INSERT INTO department(department_name, location) VALUES ('Marketing','PUNE');
INSERT INTO department(department_name, location) VALUES ('SOCIAL-MEDIA','MUMBAI');


INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Rahul','Patil','rahul@example.com','1234567890','Pune','ADMIN',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Priya','Sharma','priya@example.com','1234567880','Mumbai','STAFF',2);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Amit','Deshmukh','amit@example.com','1234567990','Pune','STAFF',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Sneha','Joshi','sneha@example.com','1334567890','Nashik','STAFF',3);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Rohan','Shinde','rohan@example.com','2234567890','Mumbai','ADMIN',2);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Neha','Joshi','neha@example.com','2224567890','Pune','STAFF',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Akash','Shinde','akash@example.com','2233567890','Nagpur','STAFF',4);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUES('Pooja','Pawar','pooja@example.com','2234667890','Kolhapur','STAFF',5);


#3
SELECT * FROM department;
SELECT * FROM users;

#4
SELECT first_name,last_name,email,phone FROM users;

#5
SELECT  * FROM users WHERE city='PUNE';
#6
SELECT * FROM users WHERE city='Pune' AND role='STAFF' AND is_active=TRUE;
#7
SELECT * FROM users WHERE city IN('Mumbai','Nashik');
#8
SELECT * FROM users ORDER BY first_name ;
#9
SELECT * FROM users ORDER BY id DESC LIMIT 5;
#10
SELECT first_name,last_name, department_name FROM users NATURAL JOIN department;
#11
SELECT first_name,last_name, email FROM users NATURAL JOIN department WHERE department_name='IT';
#12
SELECT first_name,last_name, location FROM users NATURAL JOIN department WHERE location='Mumbai';
#13
SELECT first_name,last_name, department_name FROM users NATURAL JOIN department WHERE role="ADMIN";
#14
SELECT first_name,last_name, department_name FROM users NATURAL JOIN department WHERE city="PUNE";
#15
SELECT first_name,last_name, department_name FROM users NATURAL JOIN department ORDER BY department_name;


