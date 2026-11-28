package io.github.yoyocjm.bookdemo;

import io.github.yoyocjm.bookdemo.browse.BookRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

/** 首页：推荐区固定读样例 ID 1、2、4。 */
@Controller
public class HomeController {

    private static final List<Long> RECOMMENDED_IDS = List.of(1L, 2L, 4L);

    private final BookRepository books;

    public HomeController(BookRepository books) {
        this.books = books;
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("books", books.findByIds(RECOMMENDED_IDS));
        return "index";
    }
}
