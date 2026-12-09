/*
Datasets: Authors & Books

+-----------+-----------------+-------------+
| author_id | author_name     | country     |
+-----------+-----------------+-------------+
| 1         | R. K. Narayan   | India       |
| 2         | Agatha Christie | UK          |
| 3         | Haruki Murakami | Japan       |
| 4         | Ruskin Bond     | India       |
+-----------+-----------------+-------------+

+---------+------------------------------+-----------+------------------+
| book_id | title                        | author_id | published_year   |
+---------+------------------------------+-----------+------------------+
| 10      | Malgudi Days                 | 1         | 1943             |
| 11      | Murder on the Orient Express | 2         | 1934             |
| 12      | Kafka on the Shore           | 3         | 2002             |
| 13      | The Guide                    | 1         | 1958             |
| 14      | Norwegian Wood               | 3         | 1987             |
+---------+------------------------------+-----------+------------------+
*/
-- 1. List each book's title along with its author_name using an INNER JOIN.
SELECT Books.title, Authors.author_name 
FROM Books
INNER JOIN Authors ON Books.author_id = Authors.author_id;

-- 2. Find all books written by authors from 'India' (show title, author_name, and country).
SELECT Books.title, Authors.author_name, Authors.country 
FROM Books
INNER JOIN Authors ON Books.author_id = Authors.author_id
WHERE Authors.country = 'India';

-- 3. List all books along with their author_name and published_year, sorted by published_year from oldest to newest.
SELECT Books.title, Authors.author_name, Books.published_year 
FROM Books
INNER JOIN Authors ON Books.author_id = Authors.author_id
ORDER BY Books.published_year ASC;

-- 4. Find the title and author_name for books published after 1980.
SELECT Books.title, Authors.author_name 
FROM Books
INNER JOIN Authors ON Books.author_id = Authors.author_id
WHERE Books.published_year > 1980;

-- 5. Find distinct author_name values for authors who have at least one book listed in the Books table.
SELECT DISTINCT Authors.author_name 
FROM Authors
INNER JOIN Books ON Authors.author_id = Books.author_id;
