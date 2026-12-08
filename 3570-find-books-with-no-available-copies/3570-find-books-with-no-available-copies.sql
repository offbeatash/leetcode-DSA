/* Write your T-SQL query statement below */
select
    l.book_id,
    l.title,
    l.author,
    l.genre,
    l.publication_year,
    count(b.book_id) as current_borrowers
from library_books l
inner join borrowing_records b
    on b.book_id = l.book_id
where b.return_date is NULL
group by l.book_id, l.title, l.author, l.genre, l.publication_year, l.total_copies
having count(b.book_id) = l.total_copies
order by current_borrowers desc, l.title asc;