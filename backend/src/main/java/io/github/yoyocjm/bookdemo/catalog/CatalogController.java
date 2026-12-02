package io.github.yoyocjm.bookdemo.catalog;

import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class CatalogController {

    private static final List<String> GROUP_ORDER = List.of("文学", "流行", "文化", "生活", "经管", "科技");
    private final CatalogRepository catalog;

    public CatalogController(CatalogRepository catalog) {
        this.catalog = catalog;
    }

    @GetMapping("/search")
    public String search(@RequestParam(name = "q", defaultValue = "") String query, Model model) {
        String keyword = trimKeyword(query);
        model.addAttribute("q", keyword);
        model.addAttribute("books", keyword.isEmpty() ? List.of() : catalog.search(keyword));
        return "catalog/search";
    }

    @GetMapping("/tags")
    public String tags(@RequestParam(name = "q", defaultValue = "") String query, Model model) {
        String keyword = trimKeyword(query);
        var summaries = catalog.findTagSummaries();
        if (!keyword.isEmpty()) {
            var exact = summaries.stream()
                    .filter(tag -> tag.name().equalsIgnoreCase(keyword) || tag.slug().equalsIgnoreCase(keyword))
                    .findFirst();
            if (exact.isPresent()) {
                return "redirect:/tags/" + exact.get().slug();
            }
            String term = keyword.toLowerCase(Locale.ROOT);
            model.addAttribute("tagMatches", summaries.stream()
                    .filter(tag -> tag.name().toLowerCase(Locale.ROOT).contains(term) || tag.slug().contains(term))
                    .toList());
        }
        var tagsByGroup = summaries.stream().collect(Collectors.groupingBy(CatalogRepository.TagSummary::groupName));
        model.addAttribute("tagQuery", keyword);
        model.addAttribute("tagGroups", GROUP_ORDER.stream()
                .filter(tagsByGroup::containsKey)
                .map(group -> new TagGroup(group, tagsByGroup.get(group)))
                .toList());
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

        String activeSort = List.of("id", "recent", "rating").contains(sort) ? sort : "id";
        view.addObject("tag", tag.get());
        view.addObject("books", catalog.findBooksByTag(slug, activeSort));
        view.addObject("sort", activeSort);
        view.addObject("relatedTags", catalog.findRelatedTags(slug));
        return view;
    }

    public record TagGroup(String name, List<CatalogRepository.TagSummary> tags) {}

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
