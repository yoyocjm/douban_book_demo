package io.github.yoyocjm.bookdemo.catalog;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class CatalogController {

    private final CatalogRepository catalog;

    public CatalogController(CatalogRepository catalog) {
        this.catalog = catalog;
    }

    @GetMapping("/search")
    public String search(@RequestParam(name = "q", defaultValue = "") String query, Model model) {
        String keyword = trimKeyword(query);
        model.addAttribute("q", keyword);
        model.addAttribute("books", keyword.isEmpty() ? List.of() : catalog.searchByTitle(keyword));
        return "catalog/search";
    }

    @GetMapping("/tags")
    public String tags(Model model) {
        model.addAttribute("tags", catalog.findAllTags());
        return "catalog/tags";
    }

    @GetMapping("/tags/{slug}")
    public ModelAndView tagBooks(@PathVariable("slug") String slug,
            @RequestParam(name = "sort", defaultValue = "id") String sort) {
        var view = new ModelAndView("catalog/tag-books");
        var tag = catalog.findTag(slug);
        if (tag.isEmpty()) {
            view.setStatus(HttpStatus.NOT_FOUND);
            return view;
        }

        boolean sortByRating = "rating".equals(sort);
        view.addObject("tag", tag.get());
        view.addObject("books", catalog.findBooksByTag(slug, sortByRating));
        view.addObject("sortByRating", sortByRating);
        return view;
    }

    private static String trimKeyword(String value) {
        int start = 0;
        int end = value.length();
        while (start < end && isKeywordSpace(value.charAt(start))) {
            start++;
        }
        while (end > start && isKeywordSpace(value.charAt(end - 1))) {
            end--;
        }
        return value.substring(start, end);
    }

    private static boolean isKeywordSpace(char character) {
        return Character.isWhitespace(character) || Character.isSpaceChar(character);
    }
}
