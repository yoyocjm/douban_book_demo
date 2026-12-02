package io.github.yoyocjm.bookdemo.catalog;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class CatalogRepository {

    private static final RowMapper<Book> BOOK_ROW = (row, number) -> new Book(
            row.getLong("id"), row.getString("title"), row.getString("author"),
            row.getBigDecimal("rating"), row.getString("cover"));

    private static final RowMapper<Tag> TAG_ROW = (row, number) ->
            new Tag(row.getString("slug"), row.getString("name"));

    private final JdbcTemplate jdbc;

    public CatalogRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<Book> search(String keyword) {
        return jdbc.query("""
                SELECT id, title, author, rating, cover
                FROM books
                WHERE LOCATE(?, title) > 0 OR LOCATE(?, author) > 0 OR REPLACE(isbn, '-', '') = ?
                ORDER BY id ASC
                """, BOOK_ROW, keyword, keyword, keyword.replace("-", ""));
    }

    public List<Tag> findAllTags() {
        return jdbc.query("SELECT slug, name FROM tags ORDER BY slug ASC", TAG_ROW);
    }

    public Optional<Tag> findTag(String slug) {
        return jdbc.query("SELECT slug, name FROM tags WHERE slug = ?", TAG_ROW, slug)
                .stream()
                .findFirst();
    }

    public List<Book> findBooksByTag(String slug, boolean sortByRating) {
        String orderBy = sortByRating ? "b.rating DESC, b.id ASC" : "b.id ASC";
        return jdbc.query("""
                SELECT b.id, b.title, b.author, b.rating, b.cover
                FROM books b
                JOIN book_tags bt ON bt.book_id = b.id
                WHERE bt.tag_slug = ?
                ORDER BY %s
                """.formatted(orderBy), BOOK_ROW, slug);
    }

    public record Book(long id, String title, String author, BigDecimal rating, String cover) {
    }

    public record Tag(String slug, String name) {
    }
}
