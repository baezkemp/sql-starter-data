Update book
Set available = 0
where book_id = 5;

insert into loan (date_out, book_id, patron_id)
Values ('2020-10-19', 5, 5);

Update patron
Set loan_id = (select loan_id from loan where book_id = 5 and date_in is null)
where patron_id = 5