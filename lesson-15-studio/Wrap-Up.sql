select genres
from genre
where genre_id in(
SELECT genre_id FROM loan inner join book on loan.book_id = book.book_id
      WHERE date_in is null)
