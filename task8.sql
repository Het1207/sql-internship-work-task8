CREATE DATABASE library_db;
USE library_db;

-- Procedure: Get all books of a given author

DELIMITER $$

CREATE PROCEDURE GetBooksByAuthor(IN authorName VARCHAR(100))
BEGIN
    SELECT b.Book_ID, b.Title
    FROM Book b
    JOIN Author a ON b.Author_ID = a.Author_ID
    WHERE a.Author_Name = authorName;
END $$

DELIMITER ;

CALL GetBooksByAuthor('Chetan Bhagat');

-- Function: Calculate late fine

DELIMITER $$

CREATE FUNCTION CalculateFine(daysLate INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE fineAmount INT;

    IF daysLate <= 0 THEN
        SET fineAmount = 0;
    ELSEIF daysLate <= 5 THEN
        SET fineAmount = daysLate * 5;
    ELSE
        SET fineAmount = (5 * 5) + ((daysLate - 5) * 10);
    END IF;

    RETURN fineAmount;
END $$

DELIMITER ;

SELECT CalculateFine(7) AS FineAmount;



DROP PROCEDURE IF EXISTS GetBooksByAuthor;


DROP FUNCTION IF EXISTS CalculateFine;




