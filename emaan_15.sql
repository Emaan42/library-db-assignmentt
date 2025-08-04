CREATE DATABASE library_db;


CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    year_published INT,
    is_available BOOLEAN,
    price INT,
    publication VARCHAR(255)
);


INSERT INTO books (title, author, year_published, is_available, price, publication) VALUES
('The Da Vinci Code', 'Dan Brown', 2003, TRUE, 520, 'Doubleday'),
('The Firm', 'John Grisham', 1991, TRUE, 480, 'Doubleday'),
('Gone Girl', 'Gillian Flynn', 2012, FALSE, 680, 'Crown Publishing'),
('Along Came a Spider', 'James Patterson', 1993, TRUE, 499, 'Little, Brown and Company'),
('The Silent Patient', 'Alex Michaelides', 2019, TRUE, 799, 'Celestial Press'),
('Kiss the Girls', 'James Patterson', 1995, FALSE, 520, 'Little, Brown and Company'),
('The Woman in the Window', 'A.J. Finn', 2018, TRUE, 590, 'William Morrow'),
('The Girl with the Dragon Tattoo', 'Stieg Larsson', 2005, TRUE, 750, 'Norstedts Forlag'),
('Before I Go to Sleep', 'S.J. Watson', 2011, TRUE, 550, 'HarperCollins'),
('The Bourne Identity', 'Robert Ludlum', 1980, TRUE, 650, 'Bantam Books'),
('The Reversal', 'Michael Connelly', 2010, TRUE, 480, 'Little, Brown and Company'),
('Behind Closed Doors', 'B.A. Paris', 2016, FALSE, 570, 'St. Martins Press'),
('The Girl on the Train', 'Paula Hawkins', 2015, FALSE, 620, 'Riverhead Books'),
('Lock Every Door', 'Riley Sager', 2019, TRUE, 540, 'Dutton Books'),
('The Silence of the Lambs', 'Thomas Harris', 1988, TRUE, 550, 'St. Martins Press');


SELECT * FROM books
WHERE year_published > 2000;


SELECT * FROM books
WHERE price < 599
ORDER BY year_published DESC;


SELECT * FROM books
ORDER BY price DESC
LIMIT 3;


SELECT * FROM books
ORDER BY year_published DESC
OFFSET 2
LIMIT 2;



SELECT * FROM books
WHERE publication = 'Doubleday'
ORDER BY title ASC;












