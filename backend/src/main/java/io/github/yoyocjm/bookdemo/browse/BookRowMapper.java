package io.github.yoyocjm.bookdemo.browse;

import org.springframework.jdbc.core.RowMapper;

/**
 * books 表一行 -> Book。B 的搜索、标签查询请直接复用：
 *   jdbcTemplate.query("SELECT b.* FROM books b ...", BookRowMapper.INSTANCE, ...)
 * 查询必须带出 books 表的全部列（SELECT b.* 即可）。
 */
public final class BookRowMapper {

    private BookRowMapper() {
    }

    public static final RowMapper<Book> INSTANCE = (rs, rowNum) -> {
        Book book = new Book();
        book.setId(rs.getLong("id"));
        book.setTitle(rs.getString("title"));
        book.setAuthor(rs.getString("author"));
        book.setIsbn(rs.getString("isbn"));
        book.setPublisher(rs.getString("publisher"));
        book.setPublishDate(rs.getString("publish_date"));
        book.setRating(rs.getBigDecimal("rating"));
        book.setDescription(rs.getString("description"));
        book.setCover(rs.getString("cover"));
        book.setProducer(rs.getString("producer"));
        book.setPages(rs.getString("pages"));
        book.setBinding(rs.getString("binding"));
        book.setPrice(rs.getString("price"));
        book.setSeries(rs.getString("series"));
        int ratingCount = rs.getInt("rating_count");
        book.setRatingCount(rs.wasNull() ? null : ratingCount);
        book.setStar5(rs.getBigDecimal("star5"));
        book.setStar4(rs.getBigDecimal("star4"));
        book.setStar3(rs.getBigDecimal("star3"));
        book.setStar2(rs.getBigDecimal("star2"));
        book.setStar1(rs.getBigDecimal("star1"));
        book.setAuthorIntro(rs.getString("author_intro"));
        book.setTranslator(rs.getString("translator"));
        book.setSourceUrl(rs.getString("source_url"));
        return book;
    };
}
