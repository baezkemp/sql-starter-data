-- 16.5.2. Warm-up Queries
	-- 1. Return the mystery book titles and their ISBNs.
SELECT title, isbn
FROM genre JOIN book ON
	genre.genre_id = book.genre_id
WHERE genres = "Mystery";

    -- 2. Return all of the titles and author’s first and last names for books written by authors who are currently living.
SELECT title, first_name, last_name
FROM author JOIN book ON
	author.author_id = book.author_id
WHERE deathday IS NULL;

-- 16.5.3. Loan Out a Book
	-- 1. Change available to FALSE for the appropriate book.
    -- 2. Add a new row to the loan table with today’s date as the date_out and the ids in the row matching the appropriate patron_id and book_id.
    -- 3. Update the appropriate patron with the loan_id for the new row created in the loan table.
UPDATE book
SET available = FALSE
WHERE book_id = 21;

INSERT INTO loan (patron_id, date_out, date_in, book_id)
VALUES(35, CURDATE(), NULL, 21);

UPDATE patron
SET loan_id = LAST_INSERT_ID()
WHERE patron_id = 35;

-- 16.5.4. Check a Book Back In
	-- 1. Change available to TRUE for the appropriate book.
    -- 2. Update the appropriate row in the loan table with today’s date as the date_in.
    -- 3. Update the appropriate patron changing loan_id back to null.

UPDATE book
SET available = true
WHERE book_id = 21;

UPDATE loan
SET date_in = CURDATE()
WHERE patron_id = 35 and book_id = 21 and date_in IS NULL;

UPDATE patron
SET loan_id = NULL
WHERE patron_id = 35;

-- 16.5.5. Wrap-up Query
SELECT first_name, last_name, genres
FROM patron JOIN loan ON
	patron.patron_id = loan.patron_id
		INNER JOIN book ON
			loan.book_id = book.book_id
				INNER JOIN genre ON
					book.genre_id = genre.genre_id
WHERE available = FALSE;