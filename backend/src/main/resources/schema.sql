-- 表结构（A 维护，B 的查询按此结构写）
-- H2 内存库 jdbc:h2:mem:bookdemo，启动时先执行本文件，再执行 data.sql
-- 字段对照豆瓣读书图书详情页。B 的查询用 SELECT * / SELECT b.* 即可，新增列不影响。

DROP TABLE IF EXISTS book_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS books;

CREATE TABLE books (
    id           INT           PRIMARY KEY,          -- 本地固定 ID，不自增
    title        VARCHAR(200)  NOT NULL,
    author       VARCHAR(200)  NOT NULL,
    isbn         VARCHAR(20),                        -- 字符串
    publisher    VARCHAR(200),
    publish_date VARCHAR(20),                        -- 字符串，如 2008-1
    rating       DECIMAL(3, 1),                      -- 豆瓣评分，如 8.9
    description  VARCHAR(4000),                      -- 内容简介，段落用换行符分隔
    cover        VARCHAR(200),                       -- 站内路径，如 /img/covers/1.jpg
    -- 以下为对照原站详情页补充的字段，均可为空
    producer     VARCHAR(100),                       -- 出品方
    pages        VARCHAR(20),                        -- 页数
    binding      VARCHAR(50),                        -- 装帧
    price        VARCHAR(30),                        -- 定价（原样保存，如 23.00 或 28.00元）
    series       VARCHAR(200),                       -- 丛书
    rating_count INT,                                -- 评价人数
    star5        DECIMAL(4, 1),                      -- 五星到一星占比（%）
    star4        DECIMAL(4, 1),
    star3        DECIMAL(4, 1),
    star2        DECIMAL(4, 1),
    star1        DECIMAL(4, 1),
    author_intro VARCHAR(2000),                      -- 作者简介
    home_category VARCHAR(32),                       -- 首页分类
    home_position INT,                               -- 当前首页书单的展示顺序
    show_on_home BOOLEAN NOT NULL DEFAULT TRUE,      -- 是否收录在首页书架
    translator VARCHAR(150),
    source_url VARCHAR(240)
);

CREATE TABLE tags (
    slug VARCHAR(50)  PRIMARY KEY,                   -- sci-fi / literature
    name VARCHAR(50)  NOT NULL,                      -- 科幻 / 文学
    tag_group VARCHAR(20) NOT NULL DEFAULT '文学'
);

CREATE TABLE book_tags (
    book_id  INT         NOT NULL,
    tag_slug VARCHAR(50) NOT NULL,
    PRIMARY KEY (book_id, tag_slug),
    FOREIGN KEY (book_id)  REFERENCES books (id),
    FOREIGN KEY (tag_slug) REFERENCES tags (slug)
);
