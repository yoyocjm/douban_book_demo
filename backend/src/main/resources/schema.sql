CREATE TABLE books (
    id BIGINT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    publisher VARCHAR(200) NOT NULL,
    publish_date VARCHAR(10) NOT NULL,
    rating DECIMAL(3, 1) NOT NULL CHECK (rating BETWEEN 0 AND 10),
    description VARCHAR(2000) NOT NULL,
    cover VARCHAR(255) NOT NULL
);

CREATE TABLE tags (
    slug VARCHAR(64) PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE book_tags (
    book_id BIGINT NOT NULL,
    tag_slug VARCHAR(64) NOT NULL,
    PRIMARY KEY (book_id, tag_slug),
    FOREIGN KEY (book_id) REFERENCES books(id),
    FOREIGN KEY (tag_slug) REFERENCES tags(slug)
);
