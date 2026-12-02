package io.github.yoyocjm.bookdemo;

import io.github.yoyocjm.bookdemo.browse.BookRepository;
import io.github.yoyocjm.bookdemo.browse.Tag;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
public class HomeController {

    private static final int PAGE_SIZE = 10;
    private static final List<Tag> HOME_CATEGORIES = List.of(
            new Tag("literature", "文学"), new Tag("fiction", "小说"),
            new Tag("history", "历史文化"), new Tag("society", "社会纪实"),
            new Tag("science", "科学新知"), new Tag("arts", "艺术设计"),
            new Tag("business", "商业经管"), new Tag("comics", "绘本漫画"));
    private static final Map<String, String> CHART_CATEGORIES = Map.of(
            "literature", "literary", "fiction", "novel", "history", "history",
            "society", "social", "arts", "art", "comics", "comics");
    private static final List<Tag> CHART_TABS = HOME_CATEGORIES.stream()
            .filter(tab -> CHART_CATEGORIES.containsKey(tab.getSlug())).toList();
    private static final List<String> ACTIVITY_TYPES = List.of("读书专题", "直播活动", "名家问答", "共读交流", "鉴书团");
    private static final List<SidebarTagGroup> SIDEBAR_TAG_GROUPS = List.of(
            new SidebarTagGroup("文学", List.of("小说", "随笔", "日本文学", "散文", "诗歌", "童话", "名著", "港台")),
            new SidebarTagGroup("流行", List.of("漫画", "推理", "绘本", "科幻", "青春", "言情", "奇幻", "武侠")),
            new SidebarTagGroup("文化", List.of("历史", "哲学", "传记", "设计", "电影", "建筑", "回忆录", "音乐")),
            new SidebarTagGroup("生活", List.of("旅行", "励志", "教育", "职场", "美食", "健康", "灵修", "家居")),
            new SidebarTagGroup("经管", List.of("经济学", "管理", "商业", "金融", "营销", "理财", "股票", "企业史")),
            new SidebarTagGroup("科技", List.of("科普", "互联网", "编程", "交互设计", "算法", "通信", "神经网络")));

    private final BookRepository books;
    private final HomeHighlights highlights = HomeHighlights.load();

    public HomeController(BookRepository books) {
        this.books = books;
    }

    @GetMapping("/")
    public String index(@RequestParam(name = "tag", defaultValue = "") String tag,
                        @RequestParam(name = "category", defaultValue = "") String category,
                        @RequestParam(name = "page", defaultValue = "1") int requestedPage,
                        @RequestParam(name = "chart", defaultValue = "") String chart,
                        Model model) {
        var releaseBooks = books.findHomeBooks(tag, category);
        int pageCount = Math.max(1, Math.ceilDiv(releaseBooks.size(), PAGE_SIZE));
        int page = Math.clamp(requestedPage, 1, pageCount);
        int first = (page - 1) * PAGE_SIZE;
        model.addAttribute("activeTag", tag);
        model.addAttribute("activeCategory", category);
        String selectedChart = CHART_CATEGORIES.containsKey(chart) ? chart : "";
        model.addAttribute("activeChart", selectedChart);
        model.addAttribute("categories", HOME_CATEGORIES);
        model.addAttribute("books", releaseBooks.subList(first, Math.min(first + PAGE_SIZE, releaseBooks.size())));
        model.addAttribute("releaseCount", releaseBooks.size());
        model.addAttribute("page", page);
        model.addAttribute("pageCount", pageCount);
        model.addAttribute("sidebarTagGroups", SIDEBAR_TAG_GROUPS);
        model.addAttribute("localTagSlugs", books.findAllTags().stream()
                .collect(Collectors.toMap(Tag::getName, Tag::getSlug, (firstSlug, otherSlug) -> firstSlug)));
        model.addAttribute("activityTypes", ACTIVITY_TYPES);
        model.addAttribute("activities", highlights.activities());
        model.addAttribute("news", highlights.news());
        model.addAttribute("chartTabs", CHART_TABS);
        model.addAttribute("chartUrl", "https://book.douban.com/chart?subcat=" + CHART_CATEGORIES.getOrDefault(selectedChart, "all"));
        model.addAttribute("rankedBooks", highlights.charts().getOrDefault(selectedChart, List.of()));
        model.addAttribute("bestsellers", highlights.bestsellers());
        model.addAttribute("classics", highlights.classics());
        model.addAttribute("ebooks", highlights.ebooks());
        return "index";
    }

    public record SidebarTagGroup(String heading, List<String> labels) {}
}
