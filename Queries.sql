USE coffee_shop

--Books Published After the year 2000
SELECT *
FROM books
WHERE YEAR(published_year) > 2000
ORDER BY title; 

--Member From Selected Cities
SELECT *
FROM members
WHERE city IN ('Istanbul','Ankara');

-- # of Books By Genre
SELECT 
	genre,
	COUNT(genre) as TotalNoBooks
FROM books
GROUP BY genre;

-- Shows who took which
SELECT
	l.loan_id,
	m.name,
	b.title,
	CASE
		WHEN l.return_date IS NOT NULL 
		THEN 'Returned'
		ELSE 'Not-Returned'
		END AS Status
FROM loans AS l
LEFT JOIN members AS m
ON l.member_id = m.member_id
LEFT JOIN books AS b
ON l.book_id = b.book_id;

-- Most Borrowed 3 Books
SELECT TOP 3
	l.book_id,
	title,
	COUNT(l.book_id) AS NoTimesBorrowed
FROM
	loans AS l
LEFT JOIN books AS b
ON l.book_id = b.book_id
GROUP BY
	l.book_id,
	title
ORDER BY COUNT(l.book_id) DESC;

--Member with most loan
SELECT TOP 1 m.name,
COUNT(m.name) AS NumberofLoans
FROM loans AS l
LEFT JOIN members AS m
ON l.member_id = m.member_id
GROUP BY
	m.name

--Who never borrowed
SELECT m.name AS Members_Never_Borrowed
FROM loans AS l
RIGHT JOIN members AS m
ON l.member_id = m.member_id
WHERE
	l.member_id IS NULL