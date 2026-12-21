Update book
Set available = 1
where book_id = 27;

update loan
set date_in = '2020-10-19'
where loan_id = 4;

Update patron
Set loan_id = null
where patron_id = 9;