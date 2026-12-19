CREATE DATABASE coffee_shop;

USE coffee_shop;

CREATE TABLE books (
	book_id INT NOT NULL,
	title VARCHAR(500) NOT NULL,
	author VARCHAR(50),
	genre VARCHAR(50),
	published_year DATE,
	CONSTRAINT pk_books PRIMARY KEY(book_id)
	);

CREATE TABLE members (
	member_id INT NOT NULL,
	name VARCHAR(100) NOT NULL,
	city VARCHAR(50),
	joined_date DATETIME,
	CONSTRAINT pk_members PRIMARY KEY(member_id)
	);

CREATE TABLE loans (
	loan_id INT NOT NULL,
	book_id INT NOT NULL,
	member_id INT NOT NULL,
	loan_date DATETIME NOT NULL,
	return_date DATETIME,
	CONSTRAINT pk_loans PRIMARY KEY(loan_id)
	);

