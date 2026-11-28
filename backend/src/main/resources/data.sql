-- 评分用于演示排序，简介为自行概括。书目版本来源按本地 ID 排列。
-- 1 三体 https://ndlsearch.ndl.go.jp/books/R100000001-I14211113132127
-- 2 流浪地球 https://opac.cdclib.cn/opac/book/1002832897
-- 3 球状闪电 https://opac.cdclib.cn/opac/book/1000390265?flag=printer&view=simple
-- 4 活着 https://ci.nii.ac.jp/ncid/BB18302011
-- 5 围城 https://libm.nwupl.edu.cn/bookInfo_0100056470.html
-- 6 城南旧事 https://ci.nii.ac.jp/ncid/BA89939190

INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover)
VALUES
    (1, '三体', '刘慈欣', '9787536692930', '重庆出版社', '2008-01', 8.8,
     '纳米材料研究者汪淼追查一连串异常事件，逐渐发现地球与一个外星文明的联系。', '/covers/placeholder.png'),
    (2, '流浪地球', '刘慈欣', '9787110102459', '科学普及出版社', '2021-05', 9.1,
     '太阳即将威胁地球的生存，人类为地球装上发动机，试图带着家园一起驶向新的恒星。', '/covers/placeholder.png'),
    (3, '球状闪电', '刘慈欣', '9787536484276', '四川科学技术出版社', '2016', 8.6,
     '一次童年遭遇促使陈博士研究球状闪电，这项研究逐渐牵涉到新的物理发现和军事用途。', '/covers/placeholder.png'),
    (4, '活着', '余华', '9787506365437', '作家出版社', '2012-08', 9.0,
     '福贵从富家子弟变成务农者，亲历家庭变故和时代动荡，在一次次失去之后继续生活。', '/covers/placeholder.png'),
    (5, '围城', '钱锺书', '9787020024759', '人民文学出版社', '1991', 8.9,
     '方鸿渐留学归来，在求职、交友和婚姻中几经碰壁，故事以讽刺的笔调写出他的选择和处境。', '/covers/placeholder.png'),
    (6, '城南旧事', '林海音', '9787020066919', '人民文学出版社', '2008-05', 8.7,
     '小女孩英子在老北京城南长大，邻里相处和一次次离别让她逐渐看见成人世界的复杂。', '/covers/placeholder.png');

INSERT INTO tags (slug, name)
VALUES ('sci-fi', '科幻'), ('literature', '文学');

INSERT INTO book_tags (book_id, tag_slug)
VALUES
    (1, 'sci-fi'),
    (1, 'literature'),
    (2, 'sci-fi'),
    (3, 'sci-fi'),
    (4, 'literature'),
    (5, 'literature'),
    (6, 'literature');
