package io.github.yoyocjm.bookdemo.browse;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * 图书。字段与 books 表一一对应。A、B 的页面和查询共用这个类。
 * 用普通 getter 而不是 record，保证 Thymeleaf 里 book.title 这类写法稳定可用。
 */
public class Book {

    public static final String DEFAULT_COVER = "/img/covers/default.svg";

    private long id;
    private String title;
    private String author;
    private String isbn;
    private String publisher;
    private String publishDate;
    private BigDecimal rating;
    private String description;
    private String cover;
    private String producer;
    private String pages;
    private String binding;
    private String price;
    private String series;
    private Integer ratingCount;
    private BigDecimal star5;
    private BigDecimal star4;
    private BigDecimal star3;
    private BigDecimal star2;
    private BigDecimal star1;
    private String authorIntro;
    private String translator;
    private String sourceUrl;

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }

    public String getPublisher() { return publisher; }
    public void setPublisher(String publisher) { this.publisher = publisher; }

    public String getPublishDate() { return publishDate; }
    public void setPublishDate(String publishDate) { this.publishDate = publishDate; }

    public BigDecimal getRating() { return rating; }
    public void setRating(BigDecimal rating) { this.rating = rating; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCover() { return cover; }
    public void setCover(String cover) { this.cover = cover; }

    public String getProducer() { return producer; }
    public void setProducer(String producer) { this.producer = producer; }

    public String getPages() { return pages; }
    public void setPages(String pages) { this.pages = pages; }

    public String getBinding() { return binding; }
    public void setBinding(String binding) { this.binding = binding; }

    public String getPrice() { return price; }
    public void setPrice(String price) { this.price = price; }

    public String getSeries() { return series; }
    public void setSeries(String series) { this.series = series; }

    public Integer getRatingCount() { return ratingCount; }
    public void setRatingCount(Integer ratingCount) { this.ratingCount = ratingCount; }

    public BigDecimal getStar5() { return star5; }
    public void setStar5(BigDecimal star5) { this.star5 = star5; }

    public BigDecimal getStar4() { return star4; }
    public void setStar4(BigDecimal star4) { this.star4 = star4; }

    public BigDecimal getStar3() { return star3; }
    public void setStar3(BigDecimal star3) { this.star3 = star3; }

    public BigDecimal getStar2() { return star2; }
    public void setStar2(BigDecimal star2) { this.star2 = star2; }

    public BigDecimal getStar1() { return star1; }
    public void setStar1(BigDecimal star1) { this.star1 = star1; }

    public String getAuthorIntro() { return authorIntro; }
    public void setAuthorIntro(String authorIntro) { this.authorIntro = authorIntro; }

    public String getTranslator() { return translator; }
    public void setTranslator(String translator) { this.translator = translator; }

    public String getSourceUrl() { return sourceUrl; }
    public void setSourceUrl(String sourceUrl) { this.sourceUrl = sourceUrl; }

    // ---------- 页面辅助 ----------

    /** 页面用的封面路径：cover 为空时退回占位图。 */
    public String getCoverUrl() {
        return (cover == null || cover.isBlank()) ? DEFAULT_COVER : cover;
    }

    /** 星级条宽度百分比：评分四舍五入到整数后乘 10，8.9 -> 90（4.5 颗星），8.4 -> 80（4 颗星）。没有评分时为 0。 */
    public int getRatingPercent() {
        return rating == null ? 0 : rating.setScale(0, RoundingMode.HALF_UP).intValue() * 10;
    }

    /** 列表里的出版信息行：作者 / 出版社 / 出版时间 / 定价，空的跳过。 */
    public String getPubLine() {
        return Stream.of(author, publisher, publishDate, price)
                .filter(s -> s != null && !s.isBlank())
                .collect(Collectors.joining(" / "));
    }

    /** 内容简介按换行拆成段落。 */
    public List<String> getDescriptionParagraphs() {
        return paragraphs(description);
    }

    /** 作者简介按换行拆成段落。 */
    public List<String> getAuthorIntroParagraphs() {
        return paragraphs(authorIntro);
    }

    private static List<String> paragraphs(String text) {
        if (text == null || text.isBlank()) {
            return List.of();
        }
        return Arrays.stream(text.split("\\R")).map(String::trim).filter(s -> !s.isEmpty()).toList();
    }
}
