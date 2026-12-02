package io.github.yoyocjm.bookdemo.catalog;

import java.util.List;
import java.util.Optional;

import io.github.yoyocjm.bookdemo.browse.Book;
import io.github.yoyocjm.bookdemo.browse.BookRowMapper;
import io.github.yoyocjm.bookdemo.browse.Tag;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class CatalogRepository {

    private static final RowMapper<Tag> TAG_ROW = (row, number) ->
            new Tag(row.getString("slug"), row.getString("name"));

    private final JdbcTemplate jdbc;

    public CatalogRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<Book> search(String keyword) {
        return jdbc.query("""
                SELECT *
                FROM books
                WHERE LOCATE(?, title) > 0 OR LOCATE(?, author) > 0 OR REPLACE(isbn, '-', '') = ?
                ORDER BY id ASC
                """, BookRowMapper.INSTANCE, keyword, keyword, keyword.replace("-", ""));
    }

    public List<TagSummary> findTagSummaries() {
        return jdbc.query("""
                SELECT t.slug, t.name, t.tag_group, COUNT(bt.book_id) AS book_count
                FROM tags t
                LEFT JOIN book_tags bt ON t.slug = bt.tag_slug
                GROUP BY t.slug, t.name, t.tag_group
                ORDER BY book_count DESC, t.slug
                """, (row, number) -> new TagSummary(row.getString("slug"), row.getString("name"),
                row.getString("tag_group"), row.getInt("book_count")));
    }

    public Optional<Tag> findTag(String slug) {
        return jdbc.query("SELECT slug, name FROM tags WHERE slug = ?", TAG_ROW, slug)
                .stream()
                .findFirst();
    }

    public List<Book> findBooksByTag(String slug, String sort) {
        String orderBy = switch (sort) {
            case "rating" -> "b.rating DESC NULLS LAST, b.id ASC";
            case "recent" -> """
                    REGEXP_REPLACE(REGEXP_REPLACE(b.publish_date, '^([0-9]{4})-([0-9])(-|$)', '$1-0$2$3'),
                        '^([0-9]{4}-[0-9]{2})-([0-9])$', '$1-0$2') DESC NULLS LAST, b.id ASC
                    """;
            default -> "b.id ASC";
        };
        return jdbc.query("""
                SELECT b.*
                FROM books b
                JOIN book_tags bt ON bt.book_id = b.id
                WHERE bt.tag_slug = ?
                ORDER BY %s
                """.formatted(orderBy), BookRowMapper.INSTANCE, slug);
    }

    public List<Tag> findRelatedTags(String slug) {
        return jdbc.query("""
                SELECT t.slug, t.name
                FROM book_tags current_tag
                JOIN book_tags related ON current_tag.book_id = related.book_id
                JOIN tags t ON t.slug = related.tag_slug
                WHERE current_tag.tag_slug = ? AND t.slug <> ?
                GROUP BY t.slug, t.name
                ORDER BY COUNT(*) DESC, t.slug
                LIMIT 8
                """, TAG_ROW, slug, slug);
    }

    public record TagSummary(String slug, String name, String groupName, int bookCount) {}
}
