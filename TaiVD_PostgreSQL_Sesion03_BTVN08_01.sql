create database librarydb;

create schema library;

create table library.books
(
    book_id        serial primary key,
    title          varchar(100) not null,
    author         varchar(50)  not null,
    published_year integer,
    available       boolean default true
);


create table library.members
(
    member_id serial primary key,
    name      text,
    email     varchar(100) unique,
    join_date date default current_date
);

ALTER TABLE library.books
ADD COLUMN genre VARCHAR(100);

ALTER TABLE  library.books
RENAME COLUMN available TO is_available