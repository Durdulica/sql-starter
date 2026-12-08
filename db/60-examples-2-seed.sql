USE examples_db;

INSERT INTO gadgets (name, brand, kind, price, stock, rating, year) VALUES
    ('Aero Pad',    'Zenta', 'Tablet',   299.00,  12, 4.5, 2021),
    ('Aero Pro',    'Zenta', 'Tablet',   459.00,   0, 4.7, 2023),
    ('Beam Lamp',   'Lumo',  'Home',      39.90,  40, 4.1, 2019),
    ('Beam Mini',   'Lumo',  'Home',      24.50,   0, NULL, 2022),
    ('Click Mouse', 'Kliq',  'Gear',      19.99, 120, 3.9, 2016),
    ('Click Pro',   'Kliq',  'Gear',      49.00,  35, 4.4, 2020),
    ('Dash Watch',  'Zenta', 'Wearable', 199.00,   8, 4.2, 2022),
    ('Dash Kit',    'Zenta', 'Wearable',  29.00,  60, NULL, 2022),
    ('Echo Boom',   'Lumo',  'Audio',    129.00,  15, 4.6, 2018),
    ('Echo Set',    'Lumo',  'Audio',    249.00,   3, 4.8, 2024),
    ('Flux Charge', 'Kliq',  'Gear',      15.00, 200, 3.5, 2012),
    ('Glow Strip',  'Lumo',  'Home',      12.00,  90, 3.8, 1999),
    ('Halo Phones', 'Zenta', 'Audio',     89.00,   0, 4.3, 2015),
    ('Ion Cable.',  'Kliq',  'Gear',       9.90, 300, NULL, 2010);

INSERT INTO trips (driver, city, route, passengers, fare, started_at) VALUES
    ('Ilie Rus',  'Cluj', 'R1', 3, 24.50, '2026-01-05 08:10:00'),
    ('Dora Vlad', 'Iasi', 'R2', 2, 18.00, '2026-01-19 17:45:00'),
    ('Sam Pop',   'Arad', 'R3', 4, 31.00, '2026-02-02 09:30:00'),
    ('Ilie Rus',  'Cluj', 'R2', 1, 12.00, '2026-02-14 21:05:00'),
    ('Ina Bors',  'Cluj', 'R1', 3, 26.00, '2026-02-27 07:55:00'),
    ('Dora Vlad', 'Iasi', 'R1', 2, 17.50, '2026-03-03 12:20:00'),
    ('Sam Pop',   'Arad', 'R3', 3, 29.00, '2026-03-15 18:40:00'),
    ('Ilie Rus',  'Cluj', 'R1', 4, 33.00, '2026-03-28 08:00:00'),
    ('Ina Bors',  'Iasi', 'R2', 2, 19.00, '2026-04-09 10:15:00'),
    ('Dora Vlad', 'Iasi', 'R2', 3, 22.00, '2026-04-21 16:30:00'),
    ('Sam Pop',   'Arad', 'R1', 1, 11.00, '2026-05-04 06:50:00'),
    ('Ilie Rus',  'Cluj', 'R3', 2, 20.00, '2026-05-16 19:25:00'),
    ('Ina Bors',  'Cluj', 'R2', 4, 35.00, '2026-05-30 13:00:00'),
    ('Dora Vlad', 'Arad', 'R1', 3, 25.00, '2026-06-06 08:45:00'),
    ('Sam Pop',   'Arad', 'R3', 2, 21.00, '2026-06-18 15:10:00'),
    ('Ilie Rus',  'Iasi', 'R2', 3, 23.50, '2026-06-25 11:35:00');

INSERT INTO artists (name, country) VALUES
    ('Nova', 'RO'), ('Lark', 'RO'), ('Mira', 'FR'), ('Tobi', 'DE'), ('Quill', 'FR');

INSERT INTO albums (title, year, artist_id) VALUES
    ('Blue Hour', 2019, 1), ('Paper Sun', 2021, 1), ('Static', 2020, 2),
    ('Les Nuits', 2018, 3), ('Eisberg', 2022, 4), ('Untitled', 2023, NULL),
    ('Night Bus', 2017, 2);

INSERT INTO fans (name, email) VALUES
    ('Ana', 'ana@mail.ro'), ('Bob', 'bob@mail.ro'), ('Cora', 'cora@mail.ro'),
    ('Dan', 'dan@mail.ro'), ('Lark', 'lark@mail.ro');

INSERT INTO purchases (fan_id, album_id, rating, bought_on) VALUES
    (1, 1, 5,    '2026-01-10'), (1, 3, 4,    '2026-02-01'), (1, 4, NULL, '2026-02-11'),
    (2, 1, 3,    '2026-01-15'), (2, 2, 5,    '2026-03-01'),
    (3, 3, 4,    '2026-02-20'), (3, 5, 5,    '2026-03-05'), (3, 2, 4,    '2026-03-09');

INSERT INTO tasks (title, status, priority, owner, due_on) VALUES
    ('Write report', 'open', 2, 'Ana', '2026-07-01'),
    ('Fix login',    'late', 3, 'Dan', '2026-06-10'),
    ('Order paper',  'todo', 1, NULL,  NULL),
    ('Plan trip',    'todo', 1, 'Ana', '2026-08-15'),
    ('Backup data',  'done', 2, 'Dan', '2026-05-30'),
    ('Call client',  'open', 3, 'Ana', '2026-07-03'),
    ('Clean desk',   'done', 1, NULL,  NULL),
    ('Update docs',  'late', 2, 'Eva', '2026-06-01');

INSERT INTO stock_categories (id, name) VALUES (1, 'Paper'), (2, 'Ink'), (3, 'Desk');

INSERT INTO stock_items (name, price, stock, category_id, added_on) VALUES
    ('Notebook',   12.50, 40, 1,    '2022-03-10'),
    ('Sketchpad',  18.00, 15, 1,    '2023-05-02'),
    ('Black Ink',   9.90, 60, 2,    '2021-11-20'),
    ('Blue Ink',    9.90,  0, 2,    '2024-01-15'),
    ('Lamp',       45.00,  7, 3,    '2020-09-01'),
    ('Chair Mat',  32.00, 12, 3,    '2025-02-08'),
    ('Stapler',    14.00, 25, NULL, '2023-12-12'),
    ('Marker Set', 21.00, 30, 2,    '2024-06-30');
