-- 课程样例。封面存放在 static/img/covers，书目来源见 source_url。
-- 图书 ID、标签固定：1 三体、2 流浪地球、3 球状闪电、4 活着、5 围城、6 城南旧事。
-- 评分为豆瓣原站评分。科幻标签评分排序结果为 1 -> 3 -> 2，文学标签为 4 -> 6 -> 5 -> 1。

INSERT INTO tags (slug, name, tag_group) VALUES
    ('fiction', '小说', '文学'), ('literature', '文学', '文学'),
    ('chinese-literature', '中国文学', '文学'), ('foreign-literature', '外国文学', '文学'),
    ('essays', '随笔', '文学'),
    ('sci-fi', '科幻', '流行'), ('mystery', '推理', '流行'), ('comics', '漫画', '流行'),
    ('history', '历史', '文化'), ('philosophy', '哲学', '文化'), ('art', '艺术', '文化'),
    ('society', '社会', '文化'), ('politics', '政治', '文化'),
    ('nature-observation', '自然观察', '生活'),
    ('business', '商业', '经管'), ('management', '管理', '经管'),
    ('popular-science', '科普', '科技');

-- 豆瓣 subject/2567698
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(1, '三体', '刘慈欣', '9787536692930', '重庆出版社', '2008-1', 8.9,
 '文化大革命如火如荼进行的同时。军方探寻外星文明的绝秘计划“红岸工程”取得了突破性进展。但在按下发射键的那一刻，历经劫难的叶文洁没有意识到，她彻底改变了人类的命运。地球文明向宇宙发出的第一声啼鸣，以太阳为中心，以光速向宇宙深处飞驰……
四光年外，“三体文明”正苦苦挣扎——三颗无规则运行的太阳主导下的百余次毁灭与重生逼迫他们逃离母星。而恰在此时。他们接收到了地球发来的信息。在运用超技术锁死地球人的基础科学之后。三体人庞大的宇宙舰队开始向地球进发……
人类的末日悄然来临。',
 '/img/covers/1.jpg', '科幻世界', '302', '平装', '23.00', '科幻世界·中国科幻基石丛书', 519667,
 62.6, 29.7, 6.5, 0.8, 0.5,
 '刘慈欣，祖籍河南，长于山西，中国科普作家协会会员，山西省作家协会会员，高级工程师。
自1999年首作《鲸歌》问世以来，刘慈欣已发表短篇科幻小说三十余篇、出版长篇科幻小说六部，并创下连续八年荣获中国科幻最高奖“银河奖”的纪录。他的长篇作品《三体》开创《科幻世界》月刊连载 原创作品的先例，成为2006年度最受关注、最畅销的科幻小说。');

-- 豆瓣 subject/3266609
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(2, '流浪地球', '刘慈欣', '9787535438379', '长江文艺出版社', '2008-11', 8.4,
 '此书为刘慈欣获中国科幻银河奖的中短篇科幻小说作品集，收录有《流浪地球》《乡村教师》《全频带阻塞干扰》等获奖佳作。',
 '/img/covers/2.jpg', NULL, '293', '平装', '28.00元', '刘慈欣科幻系列', 65012,
 42.3, 44.3, 12.1, 0.8, 0.4,
 '刘慈欣，大陆新生代科幻的主要代表作家，中国科普作协会员，山西省作家协会会员，自上世纪九十年代开始发表科幻作品，曾于1999年至2006年连续8年获得科幻小说银河奖。作品因宏伟大气、想像绚丽而获得广泛赞誉。他的科幻小说成功地将极端的空灵和厚重的现实结合起来，同时注重表现科学的内涵和美感，努力创造出一种具有中国特色的科幻文学样式。');

-- 豆瓣 subject/1192090
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(3, '球状闪电', '刘慈欣', '9787536455382', '四川科学技术出版社', '2004-7', 8.7,
 '在某个离奇的雨夜，一颗球状闪电闯进了少年的视野。它的啸叫低沉中透着尖利，像是一个鬼魂在太古的荒原上吹着埙。当鬼魂奏完乐曲，球状闪电在一瞬间将少年的父母化为灰烬，而他们身下板凳却是奇迹般的冰凉。
这一夜，少年的命运被彻底改变了，他将毕其一生去解开那个将他变成孤儿的自然之谜。但是他未曾想到，多年以后，单纯的自然科学研究被纳入进“新概念武器”开发计划，他所追寻的球状闪电变成了下一场战争中决定祖国生存或是灭亡的终极武器！
当被禁锢在终极武器中的大自然的伟力被释放时，一轮冰冷的“蓝太阳”升起在大西部的戈壁滩上，整个戈壁淹没在它的蓝光中，这个世界变得陌生而怪异。一个从未有人想像过的未来，在宇宙观测者的注视下，降临在人类面前……',
 '/img/covers/3.jpg', '科幻世界', '227', '平装', '15.00元', '科幻世界·中国科幻基石丛书', 98110,
 52.5, 38.3, 8.4, 0.6, 0.2,
 '刘慈欣，六十年代生人，祖籍河南，山西阳泉长大，高级工程师，现在山西娘子关电厂工作。上世纪九十年代末开始发表作品，第一篇发表作品为短篇小说《鲸歌》。目前为中国科普作家协会会员，被誉为中国科幻的领军人物。
刘慈欣成功地将极端的空灵和厚重的现实结合起来，同时注重表现科学的内涵和美感，努力创造出一种具有中国特色的科幻文学样式。其作品因宏伟大气、想像绚丽而获得广泛赞誉，多次获得中国科幻银河奖。');

-- 豆瓣 subject/4913064
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(4, '活着', '余华', '9787506365437', '作家出版社', '2012-8', 9.4,
 '《活着(新版)》讲述了农村人福贵悲惨的人生遭遇。福贵本是个阔少爷，可他嗜赌如命，终于赌光了家业，一贫如洗。他的父亲被他活活气死，母亲则在穷困中患了重病，福贵前去求药，却在途中被国民党抓去当壮丁。经过几番波折回到家里，才知道母亲早已去世，妻子家珍含辛茹苦地养大两个儿女。此后更加悲惨的命运一次又一次降临到福贵身上，他的妻子、儿女和孙子相继死去，最后只剩福贵和一头老牛相依为命，但老人依旧活着，仿佛比往日更加洒脱与坚强。
《活着(新版)》荣获意大利格林扎纳•卡佛文学奖最高奖项（1998年）、台湾《中国时报》10本好书奖（1994年）、香港“博益”15本好书奖（1994年）、第三届世界华文“冰心文学奖”（2002年），入选香港《亚洲周刊》评选的“20世纪中文小说百年百强”、中国百位批评家和文学编辑评选的“20世纪90年代最有影响的10部作品”。',
 '/img/covers/4.jpg', NULL, '191', '平装', '28.00元', '余华作品（2012版）', 931181,
 77.4, 20.1, 2.2, 0.2, 0.1,
 '余华，1960年出生，1983年开始写作。至今已经出版长篇小说4部，中短篇小说集6部，随笔集4部。主要作品有《兄弟》《活着》《许三观卖血记》《在细雨中呼喊》等。其作品已被翻译成20多种语言在美国、英国、法国、德国、意大利、西班牙、荷兰、瑞典、挪威、希腊、俄罗斯、保加利亚、匈牙利、捷克、塞尔维亚、斯洛伐克、波兰、巴西、以色列、日本、韩国、越南、泰国和印度等国出版。曾获意大利格林扎纳·卡佛文学奖（1998年）、法国文学和艺术骑士勋章（2004年）、中华图书特殊贡献奖（2005年）、法国国际信使外国小说奖（2008年）等。');

-- 豆瓣 subject/1008145
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(5, '围城', '钱锺书', '9787020024759', '人民文学出版社', '1991-2', 9.0,
 '《围城》是钱钟书所著的长篇小说。第一版于1947年由上海晨光出版公司出版。1949年之后，由于政治等方面的原因，本书长期无法在中国大陆和台湾重印，仅在香港出现过盗印本。1980年由作者重新修订之后，在中国大陆地区由人民文学出版社刊印。此后作者又曾小幅修改过几次。《围城》 自从出版以来，就受到许多人的推崇。由于1949年后长期无法重印，这本书逐渐淡出人们的视野。1960年代，旅美汉学家夏志清在《中国现代小说史》(A History of Modern Chinese Fiction)中对本书作出很高的评价，这才重新引起人们对它的关注。人们对它的评价一般集中在两方面，幽默的语言和对生活深刻的观察。从1990年代开始，也有人提出对本书的不同看法，认为这是一部被“拔高”的小说，并不是一部出色的作品。很多人认为这是一部幽默作品。除了各具特色的人物语言之外，作者夹叙其间的文字也显着机智与幽默。这是本书的一大特色。也有人认为这是作者卖弄文字，语言显得尖酸刻薄。但这一说法并不为大多数人接受。',
 '/img/covers/5.jpg', NULL, '359', '平装', '19.00', NULL, 464596,
 59.0, 34.1, 6.5, 0.3, 0.1,
 '钱钟书(1910－1998)，字哲良，默存，号槐聚，中国江苏无锡人，中国近代著名作家、 文学研究家。毕业于清华大学外文系，获文学学士，赴上海，到光华大学任教。后考取第三届(1935年)庚子赔款公费留学资格，名列榜首，留学英国牛津大学 埃克塞特学院。大学毕业后任教于多所高校。新中国成立后被评为一级教授。晚年就职于中国社会科学院，任副院长。其夫人杨绛也是著名作家，育有一女钱媛(1937年-1997年)。曾为《毛泽东选集》英文版翻译小组成员。1998年逝世，享年88岁。');

-- 豆瓣 subject/3057333
INSERT INTO books (id, title, author, isbn, publisher, publish_date, rating, description, cover, producer, pages, binding, price, series, rating_count, star5, star4, star3, star2, star1, author_intro) VALUES
(6, '城南旧事', '林海音', '9787020066919', '人民文学出版社', '2008-5', 9.2,
 '《城南旧事》是著名作家林海音女士的经典自传体小说，初版于1960年。她以超逸的文字风格，饶具魔力的文笔，透过英子童稚的双眼观看大人世界的喜怒哀乐、悲欢离合，淡淡的哀愁与沉沉的相思，感染了一代又一代读者。作者将英子眼中的北京城南风光适切地融入字里行间，在展现真实热闹的市民生活之余，更为读者架设一个明晰的时空背景。
除了不断再版的小说，著名导演吴贻弓将《城南旧事》搬上银幕并获得巨大成功，成为中国当代电影中的经典作品。',
 '/img/covers/6.jpg', '99读书人', '141', '平装', '13.00元', NULL, 32980,
 65.3, 29.9, 4.5, 0.2, 0.1,
 '林海音，中国现代著名女作家。原名林含英，小名英子，原籍台湾省苗栗县。5岁来到北京，在北京度过了她的童年与青年时期，北京也是她文学之路的起点。1948年，举家迁往台湾，在台湾她出版了众多文学佳作，被称为台湾文学的“祖母级人物”。其代表作《城南旧事》，是怀着对故乡——北京深深的眷恋写的。在小说中，作者透过主角英子童稚的双眼，向世人展现了大人世界的悲欢离合，有一种说不出来的天真，却道尽人世复杂的情感。');

-- 首页补充书目。未录入评分和现有标签，按已有数据保留原榜单和标签查询结果。
INSERT INTO books (id, title, author, publisher, publish_date, description, cover) VALUES
    (7, '个体生活：一项哲学挑战', '[德] 吕迪格尔·萨弗兰斯基', '商务印书馆', '2026-10',
     '这部哲学随笔从欧洲思想史切入，讨论个人如何面对群体、社会角色和内心生活。', '/img/covers/default.svg'),
    (8, '女孩和女人的生活', '[加] 艾丽丝·门罗', '北京十月文艺出版社', '2026-10',
     '几个彼此相连的故事跟随一个小镇女孩长大，观察家庭、友谊和对未来的想象。', '/img/covers/default.svg'),
    (9, '工作日', '[美] 乔伊斯·卡罗尔·欧茨', '北京联合出版公司', '2026-10',
     '这部短篇小说集借工作与家庭中的日常相遇，写普通生活里突然显现的紧张与不安。', '/img/covers/default.svg'),
    (10, '兔子如履薄冰', '[日] 贵志祐介', '新星出版社', '2026-12',
     '围绕一宗被质疑的判决展开的推理小说，讲述当事人如何在程序和证据之间寻找重新申辩的机会。', '/img/covers/default.svg');

INSERT INTO books (id, title, author, publisher, publish_date, description, cover, home_category, home_position) VALUES
    (11, '像哲学家一样思考', '[英] 彼得·卡夫', '广西师范大学出版社', '2026-11',
     '以哲学家的经历和问题为入口，介绍古今思想家如何处理日常生活中的选择与分歧。', '/img/covers/default.svg', 'history', 5),
    (12, '诗性的人：随笔与访谈', '[南] 丹尼洛·契斯', '上海译文出版社', '2026-11',
     '这部文集把文学评论、个人回忆和访谈放在一起，呈现作者对写作与历史的思考。', '/img/covers/default.svg', 'literature', 6),
    (13, '不可思议的生物图鉴', '[日] 沼笠航', '湖南美术出版社', '2026-11',
     '用漫画介绍动物在不同环境中的行为和适应方式，适合按主题翻阅。', '/img/covers/default.svg', 'comics', 7),
    (14, '显戮与隐诛：汉代死刑制度研究', '宋杰', '北京科学技术出版社', '2026-12',
     '结合历史文献，梳理汉代死刑的类型、执行方式与政治背景。', '/img/covers/default.svg', 'history', 8),
    (15, '完美的碎片', '[韩] 金贤美', '九州出版社', '2026-11',
     '从韩国女性的日常生活出发，观察职业、婚姻和独居选择之间的关系。', '/img/covers/default.svg', 'society', 9),
    (16, '水门事件：一段新历史', '[美] 加勒特·M.格拉夫', '山西人民出版社', '2026-11',
     '以人物、调查和公开记录梳理水门事件的经过及其政治影响。', '/img/covers/default.svg', 'society', 10),
    (17, '艺术的精神疗愈', '[法] 皮埃尔·勒马奎斯', '湖南美术出版社', '2026-11',
     '通过具体作品讨论观看艺术时的感受，以及艺术体验与日常情绪的联系。', '/img/covers/default.svg', 'arts', 11),
    (18, '跟着儿子去观鸟', '毛利', NULL, '2026-11',
     '从亲子观鸟的经历切入，记录观察自然时遇到的困难和发现。', '/img/covers/default.svg', 'science', 12),
    (19, '智能商业', '曾鸣', '中信出版社', '2018-11',
     '讨论数据、网络协同与自动化如何影响商业组织及决策。', '/img/covers/19.jpg', 'business', 13);

UPDATE books SET home_category = 'fiction' WHERE id IN (1, 2, 3, 4);
UPDATE books SET home_category = 'literature' WHERE id IN (5, 6);
UPDATE books SET home_category = 'history', home_position = 1 WHERE id = 7;
UPDATE books SET home_category = 'literature', home_position = 2 WHERE id = 8;
UPDATE books SET home_category = 'fiction', home_position = 3 WHERE id = 9;
UPDATE books SET home_category = 'fiction', home_position = 4 WHERE id = 10;

UPDATE books
    SET isbn = '9787508695761', pages = '284', binding = '精装',
        source_url = 'https://book.douban.com/subject/30357931/'
    WHERE id = 19;

-- 依据豆瓣书目详情核对的本地快照。
UPDATE books
    SET source_url = 'https://book.douban.com/subject/2567698/'
    WHERE id = 1;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/3266609/'
    WHERE id = 2;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/1192090/'
    WHERE id = 3;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/4913064/'
    WHERE id = 4;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/1008145/'
    WHERE id = 5;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/3057333/'
    WHERE id = 6;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38596791/',
        cover = '/img/covers/7.jpg',
        translator = '洪樵风 译 / 姜林静 校',
        publisher = '商务印书馆',
        producer = '雅众文化',
        publish_date = '2026-10',
        isbn = '9787100268820',
        pages = '328',
        binding = '平装',
        price = '78.00元',
        rating = 8.6,
        rating_count = 32,
        star5 = 34.4,
        star4 = 46.9,
        star3 = 15.6,
        star2 = 0.0,
        star1 = 3.1
    WHERE id = 7;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38542213/',
        cover = '/img/covers/8.jpg',
        translator = '刘丛琪',
        publisher = '北京十月文艺出版社',
        producer = '新经典文化',
        publish_date = '2026-10',
        isbn = '9787530225523',
        pages = '377',
        binding = '平装',
        price = '59元',
        series = '新经典文库：艾丽丝·门罗作品',
        rating = 8.4,
        rating_count = 50,
        star5 = 34.0,
        star4 = 50.0,
        star3 = 14.0,
        star2 = 0.0,
        star1 = 2.0
    WHERE id = 8;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/37938904/',
        cover = '/img/covers/9.jpg',
        translator = '郎子',
        publisher = '北京联合出版公司',
        producer = '未读 / 未读·真探社',
        publish_date = '2026-10',
        isbn = '9787559690692',
        pages = '384',
        binding = '平装',
        price = '78.00元',
        series = '乔伊斯·卡罗尔·欧茨作品集',
        rating = 9.0,
        rating_count = 75,
        star5 = 40.0,
        star4 = 38.7,
        star3 = 12.0,
        star2 = 5.3,
        star1 = 4.0
    WHERE id = 9;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38374438/',
        cover = '/img/covers/10.jpg',
        translator = '曹逸冰',
        publisher = '新星出版社',
        producer = '新经典文化',
        publish_date = '2026-12',
        isbn = '9787513363709',
        pages = '452',
        binding = '平装',
        price = '69.00元',
        series = '新经典·贵志祐介作品'
    WHERE id = 10;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38556568/',
        cover = '/img/covers/11.jpg',
        translator = '陶涛 / 吴旌熠 / 张荟',
        publisher = '广西师范大学出版社',
        producer = '大学问',
        publish_date = '2026-11',
        isbn = '9787577801421',
        pages = '336',
        binding = '平装',
        price = '78'
    WHERE id = 11;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38189688/',
        cover = '/img/covers/12.jpg',
        translator = '景凯旋',
        publisher = '广东人民出版社',
        publish_date = '2026-11',
        isbn = '9787218194394',
        binding = '平装',
        price = '78.00'
    WHERE id = 12;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38674733/',
        cover = '/img/covers/13.jpg',
        translator = 'Ina',
        publisher = '湖南美术出版社',
        producer = '浦睿文化',
        publish_date = '2026-11',
        isbn = '9787574612167',
        pages = '124',
        binding = '平装',
        price = '59.00'
    WHERE id = 13;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/39001961/',
        cover = '/img/covers/14.jpg',
        publisher = '北京科学技术出版社',
        producer = '记号Mark',
        publish_date = '2026-12',
        isbn = '9787571451844',
        binding = '精装',
        price = '108.00'
    WHERE id = 14;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38597178/',
        cover = '/img/covers/15.jpg',
        translator = '叶蕾蕾',
        publisher = '广西师范大学出版社',
        producer = '野spring',
        publish_date = '2026-11',
        isbn = '9787577800325',
        pages = '272',
        binding = '平装',
        price = '64.00'
    WHERE id = 15;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/37889259/',
        cover = '/img/covers/16.jpg',
        translator = '韩华',
        publisher = '山西人民出版社',
        producer = '汉唐阳光',
        publish_date = '2026-11',
        isbn = '9787203141938',
        pages = '900',
        binding = '精装',
        price = '198.00元',
        series = '之道译丛'
    WHERE id = 16;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/38177157/',
        cover = '/img/covers/17.jpg',
        translator = '刘惠芳',
        publisher = '北京联合出版公司',
        producer = '大风SilentRhapsody',
        publish_date = '2026-11',
        isbn = '9787559691255',
        pages = '204',
        binding = '平装',
        price = '139.00元',
        rating = 9.7,
        rating_count = 22,
        star5 = 54.5,
        star4 = 27.3,
        star3 = 13.6,
        star2 = 0.0,
        star1 = 4.5
    WHERE id = 17;

UPDATE books
    SET source_url = 'https://book.douban.com/subject/39042021/',
        cover = '/img/covers/18.jpg',
        publisher = '山东画报出版社',
        producer = '果麦文化',
        publish_date = '2026-11',
        isbn = '9787547456699',
        pages = '312',
        binding = '平装',
        price = '68',
        rating = 9.4,
        rating_count = 22,
        star5 = 90.9,
        star4 = 4.5,
        star3 = 4.5,
        star2 = 0.0,
        star1 = 0.0
    WHERE id = 18;

-- 搜索补充书目。版本与评分取自 2026-12-02 的豆瓣各书目页。
INSERT INTO books (id, title, author, isbn, publisher, producer, publish_date, rating,
    rating_count, description, cover, pages, binding, price, series,
    star5, star4, star3, star2, star1, source_url, show_on_home) VALUES
    (20, '三体Ⅱ：黑暗森林', '刘慈欣', '9787536693968', '重庆出版社', '科幻世界', '2008-5', 9.3,
        320018, '三体舰队来袭，地球以面壁计划组织防御。罗辑在寻找文明共存的可能时，逐渐发现宇宙沉默背后的原因。',
        '/img/covers/20.jpg', '470', '平装', '32.00', '科幻世界·中国科幻基石丛书',
        77.1, 18.9, 3.3, 0.4, 0.3, 'https://book.douban.com/subject/3066477/', FALSE),
    (21, '三体Ⅲ：死神永生', '刘慈欣', '9787229030933', '重庆出版社', '科幻世界', '2010-11', 9.2,
        298016, '三部曲的终篇跟随程心等人跨越漫长年代。地球文明在威慑、流亡与宇宙尺度的变化中寻找生存机会。',
        '/img/covers/21.jpg', '513', '平装', '38.00元', '科幻世界·中国科幻基石丛书',
        71.4, 22.7, 4.9, 0.6, 0.4, 'https://book.douban.com/subject/5363767/', FALSE),
    (22, '三体全集：地球往事三部曲', '刘慈欣', '9787229042066', '重庆出版社', '科幻世界', '2012-1', 9.5,
        222066, '重庆出版社的精装合集，收录《三体》《黑暗森林》和《死神永生》，涵盖人类与三体文明从接触到冲突的全过程。',
        '/img/covers/22.jpg', '1285', '精装', '168.00元', '科幻世界·中国科幻基石丛书',
        81.7, 15.3, 2.4, 0.3, 0.3, 'https://book.douban.com/subject/6518605/', FALSE),
    (23, '三体全集（读客电子版）', '刘慈欣', '9785214589626', '读客文化', '读客文化', '2018-11-26', 9.3,
        20094, '读客文化发行的电子书合集。该条目对应一次收录全三部的电子版，可通过原站书目核对。',
        '/img/covers/23.jpg', '1283', '电子书', NULL, NULL,
        76.5, 18.1, 3.9, 0.7, 0.8, 'https://book.douban.com/subject/33420947/', FALSE);

INSERT INTO book_tags (book_id, tag_slug) VALUES
    (1, 'sci-fi'), (2, 'sci-fi'), (3, 'sci-fi'),
    (20, 'sci-fi'), (21, 'sci-fi'), (22, 'sci-fi'), (23, 'sci-fi'),
    (1, 'literature'), (4, 'literature'), (5, 'literature'), (6, 'literature'),
    (8, 'literature'), (9, 'literature'), (12, 'literature'),
    (1, 'fiction'), (2, 'fiction'), (3, 'fiction'), (4, 'fiction'), (5, 'fiction'),
    (6, 'fiction'), (8, 'fiction'), (9, 'fiction'), (10, 'fiction'),
    (20, 'fiction'), (21, 'fiction'), (22, 'fiction'), (23, 'fiction'),
    (1, 'chinese-literature'), (2, 'chinese-literature'), (3, 'chinese-literature'),
    (4, 'chinese-literature'), (5, 'chinese-literature'), (6, 'chinese-literature'),
    (20, 'chinese-literature'), (21, 'chinese-literature'), (22, 'chinese-literature'), (23, 'chinese-literature'),
    (8, 'foreign-literature'), (9, 'foreign-literature'), (10, 'foreign-literature'), (12, 'foreign-literature'),
    (7, 'essays'), (12, 'essays'), (18, 'essays'),
    (10, 'mystery'), (13, 'comics'), (13, 'popular-science'),
    (14, 'history'), (16, 'history'), (16, 'politics'),
    (7, 'philosophy'), (11, 'philosophy'), (15, 'society'), (17, 'art'),
    (18, 'nature-observation'), (19, 'business'), (19, 'management');
