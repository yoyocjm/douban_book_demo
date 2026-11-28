package io.github.yoyocjm.bookdemo.browse;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/** A 负责的查询：按 ID 查书、首页推荐、详情页的标签。搜索和标签列表由 B 另写。 */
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

    /** 按传入的 ID 顺序返回，不存在的 ID 跳过。 */
    public List<Book> findByIds(List<Long> ids) {
        List<Book> result = new ArrayList<>();
        for (Long id : ids) {
            findById(id).ifPresent(result::add);
        }
        return result;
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
