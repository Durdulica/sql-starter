USE library_db;

-- EX-1
select * from library_db.books;

-- EX-2
select title, author from library_db.books;

-- EX-3
select title as Titlu, author as Autor, price as Pret from library_db.books;

-- EX-4
select *
from library_db.books
where
    genre = 'Programming';


-- EX-5
select *
from library_db.books
where
    genre != 'Fiction';


-- EX-6
select *
from library_db.books
where
    pages > 500;

-- EX-7
select *
from library_db.books
where
    year_published < 1950;

-- EX-8
select *
from library_db.books
where
   price >= 100;


-- EX-9
select *
from library_db.books
where
   pages >= 500 AND genre = 'Fantasy';


-- EX-10
select *
from library_db.books
where
   author = 'Yuval Noah Harari'  OR  author = 'Walter Isaacson';


-- EX-11
select *
from library_db.books
where
   genre IN ('Science','History','Biography')


-- EX-12
select *
from library_db.books
where
   genre NOT IN ('Programming','Fiction')


-- EX-13
select *
from library_db.books
where
   price between 50 and 100


-- EX-14
select *
from library_db.books
where
    year_published between 2000 and 2020


-- EX-15
select *
from library_db.books
where
    title like 'The%'


-- EX-16
select *
from library_db.books
where
    author like '%Harari%'


-- EX-17select *
from library_db.books
where
    title like '%Code' or title like '%JS'


-- EX-18
select *
from library_db.books
where
    rating IS NULL 


-- EX-19
select *
from library_db.books
where
    pages IS NULL


-- EX-20
select *
from library_db.books
where
    rating is not null and in_stock != 0


-- CH-1
select *
from library_db.books
where
    genre = 'Programming' AND rating >= 4.3 AND in_stock = 1


-- CH-2
select *
from library_db.books
where
    title LIKE '%Java%' OR title LIKE '%JS%' and year_published >= 2010


-- PR-1
select *
from library_db.books
where
    in_stock = 1 AND rating IS NOT NULL order by rating DESC, price ASC 

-- PR-2
select id, title, author,
    CASE
        WHEN pages IS NULL THEN 'pages'
        WHEN rating IS NULL THEN 'rating'
    END AS 'missing_field'
from library_db.books
where
    pages IS NULL or rating IS NULL

-- PR-3
select *
from library_db.books
where
    price > 120 AND rating < 4.0

-- PR-4
select *
from library_db.books
where
    genre = 'Programming' OR genre = 'Science' AND year_published > 2000 AND in_stock = 1 AND price < 150

-- PR-5
select *
from library_db.books
where
    pages > 600 AND price < 70

-- PR-6
select *
from library_db.books
where
    title LIKE '%THE%' AND in_stock = 0

-- PR-7
select *
from library_db.books
where
    genre IN('Biography','History') AND rating IS NULL ORDER BY year_published DESC

-- PR-8
select *
from library_db.books
where
    in_stock = 0 AND rating > 4.3

-- PR-9
select *
from library_db.books
where
    year_published < 1900 AND price > 100

-- PR-10
select *
from library_db.books
where
    price BETWEEN 0 AND 50

select *
from library_db.books
where
    price BETWEEN 51 AND 100

select *
from library_db.books
where
    price > 100

-- PR-11
select *
from library_db.books
where
    genre IN ('Programming','Fantasy') AND pages > 450 AND  rating > 4.5


-- PR-12
select *
from library_db.books
where
    author LIKE '%.%'
