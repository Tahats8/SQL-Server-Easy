--Manual & Insert Data Entry
USE coffee_shop;

INSERT INTO books (book_id, title, author, genre, published_year)
VALUES
	(1,'The Innovator`s Dilemma: The Revolutionary Book that Will Change the Way You Do Business', 'Clayton M. Christensen', 'Business','1997'),
	(2, 'The Lean Startup', 'Eric Ries','Business', '2011'),
	(3,'Start with Why: How Great Leaders Inspire Everyone to Take Action', 'Simon Sinek', 'Business', '2009'),
	(4, 'Never Split the Difference: Negotiating as if Your Life Depended on It', 'Chriss Voss; Tahl Raz', 'Business','2016'),
	(5, 'The 7 Habits of Highly Effective People: Powerful Lessons in Personal Change', 'Stephen R. Covey; Jim Collins','Self Help','1989'),
	(6, 'Influence: The Psychology of Persuasion','Robert B. Cialdini','Psychology','1984'),
	(7, 'The Five Dysfunctions of a Team', 'Patrick Lencioni', 'Business','2002'),
	(8, 'The Personal MBA: Master the Art of Business', 'Josh Kaufman', 'Business', '2010');

INSERT INTO members (member_id, name, city, joined_date)
VALUES
	(1, 'Taha Tekin', 'Istanbul', '2003-10-16'),
	(2, 'Yılmaz Yıldırır', 'Yozgat','2026-05-19'),
	(3, 'Cihangir Ceyhan', 'Adana', '2016-06-01'),
	(4, 'Behzat Ç.', 'Ankara', '2010-09-19'),
	(5, 'Ercüment Çözer', 'Istanbul', '2010-09-18'),
	(6, 'Tugce daysal', 'Mersin', '2026-10-28'),
	(7, 'Salak Buhar', 'Mersin', '2002-10-10');

INSERT INTO loans (loan_id, book_id, member_id, loan_date, return_date)
VALUES
	(1, 6, 1, '2026-10-28 18:00:00', '2026-10-28 18:10:00'),
	(2, 3, 2, '2026-05-19 09:55:45', '2026-05-29 13:20:00'),
	(3, 5, 5, '2010-09-18 12:15:00', '2010-09-25 15:42:15'),
	(4, 6, 3, '2016-09-17 12:15:00','2016-09-25 15:12:52'),
	(5, 2, 4, '2010-09-15 08:15:00','2010-09-25 15:22:35'),
	(6, 8, 2, '2026-08-28 18:25:00','2026-10-30 11:42:45'),
	(7, 1, 3, '2017-12-14 15:45:28','2018-08-15 19:42:15'),
	(8, 4, 4, '2018-11-18 09:32:47','2018-12-25 16:52:55'),
	(9, 7, 4, '2018-11-18 09:33:25','2018-12-25 16:54:15'),
	(10, 6, 5, '2019-04-08 14:15:40','2019-06-22 17:12:49'),
	(11, 2, 2, '2026-11-18 15:15:08',NULL),
	(12, 4, 1, '2026-12-10 11:24:34',NULL);

BULK INSERT dbo.books
FROM 'bestsellers_with_categories_project_edited.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK,
    CODEPAGE = '65001'
);
