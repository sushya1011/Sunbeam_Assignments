-- Q1.Create a  named mern_web_db and select it for further operations.
SHOW DATABASES;
CREATE DATABASE mern_web_db;
USE mern_web_db;

-- Table 1: Departments
CREATE TABLE departments(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNICODE NOT NULL,
    location VARCHAR(50) NOT NULL
);

-- Table 2: Users
CREATE TABLE users(
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('Admin','Staff') DEFAULT 'Staff',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT, 
    foreign key(department_id) REFERENCES departments(department_id),
    created_by timestamp default current_timestamp
);

-- Q2 Insert the following records into both tables using multiple-row INSERT statments.ALTER
-- Department Table 

INSERT INTO departments (department_name, location) VALUES ('IT', 'Pune');
INSERT INTO departments (department_name, location) VALUES ('HR', 'Mumbai');
INSERT INTO departments (department_name, location) VALUES ('Finance', 'Nashik');
INSERT INTO departments (department_name, location) VALUES ('Marketing', 'Nagpur');
INSERT INTO departments (department_name, location) VALUES ('Sales', 'Kolhapur');

-- Users TABLE

INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Rahul','Patil','rahul@emaple.com','9000000001','Pune','Admin', 1);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Priya','Sharma','priya@emaple.com','9000000002','Mumbai','Staff', 2);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Amit','Deshmukh','amitl@emaple.com','900000003','Pune','Staff', 1);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Sneha','Joshi','sneha@emaple.com','9000000004','Nashik','Staff', 3);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Rohan','Shinde','rohan@emaple.com','9000000005','Mumbai','Admin', 2);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Neha','Pawar','neha@emaple.com','9000000006','Pune','Staff', 1);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Akash','Kadam','akash@emaple.com','9000000007','Nagpur','Staff', 4);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Pooja','Jadhav','pooja@emaple.com','9000000008','Kolhapur','Staff', 5);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Aditya','More','aditya@emaple.com','9000000009','Pune','Staff', 1);
INSERT INTO users (first_name, last_name,email, phone, city, role, department_id) VALUES ('Sakshi','Kulkarni','sakshi@emaple.com','9000000010','Mumbai','Admin', 2);

-- Q3 Display all records from both the department and user tables.

SELECT * FROM departments;
SELECT * FROM users;

-- Q4 Display only the first name,last name, email and phone number of all users. 

SELECT first_name, last_name, email, phone from users;

-- Q5 Display all users belonging to pune. 

SELECT * FROM users where city='Pune';

-- Q6 Display all active Staff members belonging to pune.

SELECT * FROM users
where role='Staff' and is_active=1 and city='Pune';

-- Q7 Display all users belonging to either Mumbai or Nashik.

SELECT * FROM users
where city='Mumbai' or city='Nashik';

-- Q8 Display all users in ascending order of their first name.

SELECT * FROM users
ORDER BY first_name;

-- Q9 Display the five most recently added users based on their id.

SELECT * FROM users
ORDER BY id desc limit 5;

-- Q10 Display the first name, last name and department name of all users along with their respective departments.

SELECT first_name, last_name, department_name from users
INNER JOIN departments on users.department_id = departments.department_id;

-- Q11 Display the first name, last name and email of all users working in the IT department.

SELECT first_name, last_name, city, departments.department_name FROM users 
INNER JOIN departments on users.department_id = departments.department_id WHERE users.city = 'Pune';

-- Q12 Display the first name, last name and department location of all users working in departments located in Mumbai.

SELECT first_name, last_name, location from users
INNER JOIN departments on users.department_id = departments.department_id where departments.location='Mumbai';

-- Q13 Display the first name, last name and department name of all users having the ADMIN role along withtheir respective departments.

SELECT first_name, last_name, departments.department_name from users
INNER JOIN departments on users.department_id = departments.department_id where users.role='Admin';

-- Q14 Display the first name, last name, user city and department name of all users belonging to Pune.

 SELECT first_name, last_name, city, departments.department_name from users
 INNER JOIN departments on users.department_id = departments.department_id where users.city='Pune';

 -- Q15 Display all users along with their department names, sorted alphabetically by department name.

 SELECT users.id,users.first_name,users.last_name,users.email,users.phone,users.city,users.role,
 users.is_active,users.department_id,users.created_by,departments.department_name from users
 INNER JOIN departments on users.department_id = departments.department_id ORDER BY department_name;
