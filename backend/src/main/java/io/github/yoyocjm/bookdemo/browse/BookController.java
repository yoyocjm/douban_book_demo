package io.github.yoyocjm.bookdemo.browse;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.Optional;

/** 图书详情：/books/{id}。ID 不存在或不是数字时显示「找不到该图书」（HTTP 404）。 */
@Controller
public class BookController {

    private final BookRepository books;

    public BookController(BookRepository books) {
        this.books = books;
    }

    @GetMapping("/books/{id}")
    public String detail(@PathVariable String id, Model model, HttpServletResponse response) {
        Optional<Book> book = parseId(id).flatMap(books::findById);
        if (book.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return "book-detail";   // 模板里 book 为空时显示「找不到该图书」
        }
        model.addAttribute("book", book.get());
        model.addAttribute("tags", books.findTagsByBookId(book.get().getId()));
        return "book-detail";
    }

    private Optional<Long> parseId(String raw) {
        try {
            return Optional.of(Long.parseLong(raw));
        } catch (NumberFormatException e) {
            return Optional.empty();
        }
    }
}
