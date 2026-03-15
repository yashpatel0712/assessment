create database Pirate;
use pirate;


CREATE TABLE country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50)
);

CREATE TABLE city (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(50),
    country_id INT,
    FOREIGN KEY (country_id) REFERENCES country(country_id)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES city(city_id)
);



INSERT INTO country VALUES
(1,'Germany'),
(2,'USA'),
(3,'Croatia'),
(4,'Spain'),
(5,'Russia');


INSERT INTO city VALUES
(1,'Berlin',1),
(2,'New York',2),
(3,'Zagreb',3);


INSERT INTO customer VALUES
(1,'Anna',1),
(2,'Mark',1),
(3,'Ivan',3),
(4,'John',2);


/* task 1: (join multiple tables using left join)
List all Countries and customers related to these countries.
For each country displaying its name in English, the name of the city customer is located in as
well as the name of the customer.
Return even countries without related cities and customers. */

SELECT country.country_name, city.city_name, customer.customer_name FROM country
LEFT JOIN city
ON country.country_id = city.country_id
LEFT JOIN customer
ON city.city_id = customer.city_id;


/* task 2 : (join multiple tables using both left and inner join)
Return the list of all countries that have pairs(exclude countries which are not referenced by any
city). For such pairs return all customers.
Return even pairs of not having a single customer */


SELECT  country.country_name, city.city_name, customer.customer_name FROM country
INNER JOIN city
ON country.country_id = city.country_id
LEFT JOIN customer
ON city.city_id = customer.city_id;