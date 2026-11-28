package io.github.yoyocjm.bookdemo.browse;

/** 标签。对应 tags 表：slug 用于地址（/tags/{slug}），name 用于显示。 */
public class Tag {

    private final String slug;
    private final String name;

    public Tag(String slug, String name) {
        this.slug = slug;
        this.name = name;
    }

    public String getSlug() { return slug; }
    public String getName() { return name; }
}
