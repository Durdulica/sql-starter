-- Examples — schema for EXEMPLE.pdf (MySQL 8+)

CREATE DATABASE IF NOT EXISTS examples_db
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE examples_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS gadgets;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS purchases;
DROP TABLE IF EXISTS albums;
DROP TABLE IF EXISTS fans;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS stock_items;
DROP TABLE IF EXISTS stock_categories;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE gadgets (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    name   VARCHAR(40)   NOT NULL,
    brand  VARCHAR(30)   NOT NULL,
    kind   VARCHAR(30)   NOT NULL,
    price  DECIMAL(8, 2) NOT NULL,
    stock  INT           NOT NULL,
    rating DECIMAL(3, 1) NULL,
    year   INT           NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE trips (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    driver     VARCHAR(60)   NOT NULL,
    city       VARCHAR(40)   NOT NULL,
    route      VARCHAR(10)   NOT NULL,
    passengers INT           NOT NULL,
    fare       DECIMAL(8, 2) NOT NULL,
    started_at DATETIME      NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE artists (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    name    VARCHAR(60) NOT NULL,
    country VARCHAR(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE albums (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    title     VARCHAR(60) NOT NULL,
    year      INT         NOT NULL,
    artist_id INT         NULL,
    CONSTRAINT fk_albums_artist FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE fans (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    name  VARCHAR(60)  NOT NULL,
    email VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE purchases (
    fan_id    INT  NOT NULL,
    album_id  INT  NOT NULL,
    rating    INT  NULL,
    bought_on DATE NOT NULL,
    PRIMARY KEY (fan_id, album_id),
    CONSTRAINT fk_purchases_fan   FOREIGN KEY (fan_id)   REFERENCES fans(id)   ON DELETE CASCADE,
    CONSTRAINT fk_purchases_album FOREIGN KEY (album_id) REFERENCES albums(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tasks (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    title    VARCHAR(60) NOT NULL,
    status   VARCHAR(10) NOT NULL DEFAULT 'todo',
    priority INT         NOT NULL DEFAULT 1,
    owner    VARCHAR(30) NULL,
    due_on   DATE        NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE stock_categories (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE stock_items (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(40)   NOT NULL,
    price       DECIMAL(8, 2) NOT NULL,
    stock       INT           NOT NULL,
    category_id INT           NULL,
    added_on    DATE          NOT NULL,
    CONSTRAINT fk_items_category FOREIGN KEY (category_id) REFERENCES stock_categories(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
