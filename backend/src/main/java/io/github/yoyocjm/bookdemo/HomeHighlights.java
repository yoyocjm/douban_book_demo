package io.github.yoyocjm.bookdemo;

import org.springframework.core.io.ClassPathResource;
import tools.jackson.databind.json.JsonMapper;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/** A dated source snapshot kept with the demo so the lower homepage works offline. */
public record HomeHighlights(List<Activity> activities, List<News> news, Map<String, List<ChartBook>> charts,
                             List<Bestseller> bestsellers, List<Classic> classics, List<Ebook> ebooks) {

    static HomeHighlights load() {
        try (var input = new ClassPathResource("home-highlights.json").getInputStream()) {
            return new JsonMapper().readValue(input, HomeHighlights.class);
        } catch (IOException error) {
            throw new IllegalStateException("Could not load the homepage highlights", error);
        }
    }

    public record Activity(String title, String kind, String date, String url, String image, boolean categoryOnly) {}

    public record News(String title, String summary, String url, String image) {}

    public record ChartBook(String rank, String title, String author, String url, Double score,
                            String movement, List<String> tags, String image) {}

    public record Bestseller(String title, String author, String url, String buyUrl) {}

    public record Classic(String title, String url, String image, boolean ebook) {}

    public record Ebook(String title, String price, String url, String image) {}
}
