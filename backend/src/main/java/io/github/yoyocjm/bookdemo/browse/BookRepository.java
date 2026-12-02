package io.github.yoyocjm.bookdemo.browse;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/** 首页选书、评分榜和详情页使用的查询。 */
@Repository
public class BookRepository {

    private final JdbcTemplate jdbc;

    public BookRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public Optional<Book> findById(long id) {
        List<Book> rows = jdbc.query("SELECT * FROM books WHERE id = ?", BookRowMapper.INSTANCE, id);
        return rows.stream().findFirst();
    }

    public List<Book> findHomeBooks(String tagSlug, String category) {
        return jdbc.query("""
                SELECT b.* FROM books b
                WHERE b.show_on_home AND (? = '' OR EXISTS (
                    SELECT 1 FROM book_tags bt WHERE bt.book_id = b.id AND bt.tag_slug = ?
                )) AND (? = '' OR b.home_category = ?)
                ORDER BY b.home_position ASC NULLS LAST,
                         REGEXP_REPLACE(b.publish_date, '^([0-9]{4})-([0-9])$', '$1-0$2') DESC NULLS LAST, b.id
                """, BookRowMapper.INSTANCE, tagSlug, tagSlug, category, category);
    }

    public List<Tag> findAllTags() {
        return jdbc.query("SELECT slug, name FROM tags ORDER BY slug",
                (rs, rowNum) -> new Tag(rs.getString("slug"), rs.getString("name")));
    }

    public List<Tag> findTagsByBookId(long bookId) {
        return jdbc.query(
                "SELECT t.slug, t.name FROM tags t "
                        + "JOIN book_tags bt ON bt.tag_slug = t.slug "
                        + "WHERE bt.book_id = ? ORDER BY t.slug DESC",
                (rs, rowNum) -> new Tag(rs.getString("slug"), rs.getString("name")),
                bookId);
    }
}
