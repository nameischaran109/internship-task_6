

SELECT *
FROM Books
WHERE publication_year =
(
    SELECT MAX(publication_year)
    FROM Books
);


SELECT *
FROM Books
WHERE author_id IN
(
    SELECT author_id
    FROM Authors
);



SELECT *
FROM Authors A
WHERE EXISTS
(
    SELECT 1
    FROM Books B
    WHERE A.author_id = B.author_id
);

SELECT
    title,
    publication_year,
    (
        SELECT AVG(publication_year)
        FROM Books
    ) AS Average_Publication_Year
FROM Books;


SELECT *
FROM
(
    SELECT title, publication_year
    FROM Books
) AS BookInfo;


SELECT *
FROM Books B1
WHERE publication_year >
(
    SELECT AVG(publication_year)
    FROM Books B2
);


SELECT *
FROM Members
WHERE member_id IN
(
    SELECT member_id
    FROM Borrowings
);


SELECT *
FROM Books
WHERE book_id IN
(
    SELECT book_id
    FROM Borrowings
);


SELECT *
FROM Authors A
WHERE EXISTS
(
    SELECT 1
    FROM Books B
    WHERE A.author_id = B.author_id
);


SELECT
    author_name,
    (
        SELECT COUNT(*)
        FROM Books B
        WHERE B.author_id = A.author_id
    ) AS Total_Books
FROM Authors A;