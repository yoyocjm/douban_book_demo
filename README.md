# douban_book_demo

For IEMS5731 group

## 启动

准备 JDK 21，在仓库根目录打开终端。Maven Wrapper 优先使用 `JAVA_HOME`。按下方步骤把当前终端的 `JAVA_HOME` 和 `PATH` 指向同一套 JDK，确认 `java` 和 `javac` 都显示 21 后再启动。

项目使用 Maven Wrapper 固定 Maven 3.9.11。首次运行需要联网下载 Maven 和依赖。

### Windows PowerShell

把示例路径换成实际的 JDK 21 安装目录。即使终端的 `java -version` 已显示 21，也请执行这段检查并更新当前终端的设置。

```powershell
$jdkPath = 'E:\tools\jdk-21'
if (-not (Test-Path -LiteralPath "$jdkPath\bin\java.exe" -PathType Leaf) -or
    -not (Test-Path -LiteralPath "$jdkPath\bin\javac.exe" -PathType Leaf)) {
    throw '请把 $jdkPath 改成实际的 JDK 21 安装目录'
}
$env:JAVA_HOME = $jdkPath
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
java -version
javac -version
```

把仓库放在非 C 盘，例如 E 盘。以下命令将 Maven 发行包、依赖和下载临时文件都放在仓库的 `backend/.maven-cache` 里。

```powershell
Set-Location backend
$env:MAVEN_USER_HOME = Join-Path (Get-Location).Path '.maven-cache'
$downloadTemp = Join-Path $env:MAVEN_USER_HOME 'tmp'
New-Item -ItemType Directory -Force -Path $downloadTemp | Out-Null
$env:TEMP = $downloadTemp
$env:TMP = $downloadTemp
.\mvnw.cmd "-Dmaven.repo.local=$env:MAVEN_USER_HOME\repository" spring-boot:run
```

### macOS

先选用已安装的 JDK 21。使用便携 JDK 时，把第一行的路径改为包含 `bin/java` 和 `bin/javac` 的目录。

```bash
export JAVA_HOME="$(/usr/libexec/java_home -v 21)"
export PATH="$JAVA_HOME/bin:$PATH"
"$JAVA_HOME/bin/java" -version
"$JAVA_HOME/bin/javac" -version
```

```bash
cd backend
export MAVEN_USER_HOME="$PWD/.maven-cache"
export TMPDIR="$MAVEN_USER_HOME/tmp"
mkdir -p "$TMPDIR"
./mvnw "-Dmaven.repo.local=$MAVEN_USER_HOME/repository" spring-boot:run
```

## 开发启动验证

1. 终端出现 `Started BookDemoApplication`。
2. 打开 <http://localhost:8080/>，看到「阅览室」和新书速递。向下查看读书活动、每月热门图书榜、图书资讯和电子图书。
3. 打开 <http://localhost:8080/css/style.css>，确认能看到样式内容。
4. 回到终端按 Ctrl+C 停止应用。

应用监听本机的 8080 端口。构建时 Maven 会把 `frontend/templates`、`frontend/static` 和 Java 配置一起打入应用。Spring Boot 每次启动时会执行 `backend/src/main/resources` 下的 `schema.sql` 和 `data.sql`，在 H2 内存库中初始化 23 本书和 17 个标签。首页书架展示其中 19 本，另外 4 本可通过搜索和标签页浏览。图书封面存放在 `frontend/static/img/covers/`，详情页的原站入口可用于核对版本。

## 首页与详情验收

首页新书每排五本。用书架下方的圆形箭头或页点切换，第二页有九本书。读书活动支持分类，每组两张卡片，图书资讯每组一条。月榜按原站收录的名次展示，可独立切换分类。资讯下方是十本热门电子图书，显示采集时的标价，详情链接到豆瓣阅读。右栏有畅销图书榜、购书入口、图书 250、合作邮箱和关注入口。首页下半部分使用 2026-12-02 采集的公开数据快照。打开 `/books/999` 或 `/books/abc`，应返回 404 并显示返回首页的入口。

完整路线见 [A 部分功能说明与验证步骤](docs/A部分功能说明与验证步骤.md)。

## 搜索与标签验收

搜索页沿用公共页头里的搜索框。右栏的条目补充、影视音乐及舞台剧搜索、反馈和 OpenSearch 链接会打开豆瓣对应页面。标签总览按主题分组，显示站内书目数。点击标签可进入书单，切换综合、出版时间和评分三种排序，或从相关标签继续浏览。

| 路径 | 预期结果 |
| --- | --- |
| `/search?q=三体` | 返回 5 本，详情 ID 为 `1、20、21、22、23`。右栏链接使用当前关键词 |
| `/search?q=刘慈欣` | 找到作者匹配的 7 本书 |
| `/search?q=9787536692930` | 按 ISBN 找到《三体》 |
| `/search?q=%C2%A0%E4%B8%89%E4%BD%93%C2%A0` | 去掉两端的不换行空格，仍返回 5 本 |
| `/search?q=%20%20` 或 `/search?q=%C2%A0` | 提示输入书名、作者或 ISBN |
| `/search?q=不存在的测试书` | 显示「没有找到匹配的图书」 |
| `/tags` | 展示六组、十七个站内标签，每个标签显示对应书目数 |
| `/tags?q=科幻` | 标签直达跳转到 `/tags/sci-fi`，输入「文学」也可直接打开标签书单 |
| `/tags?q=历史类不存在` | 显示站内未找到的提示，并提供前往豆瓣查看的入口 |
| `/tags/sci-fi` | 按 ID 顺序显示 `1 → 2 → 3 → 20 → 21 → 22 → 23` |
| `/tags/sci-fi?sort=rating` | 按评分顺序显示 `22 → 20 → 23 → 21 → 1 → 3 → 2` |
| `/tags/sci-fi?sort=recent` | 按出版时间从新到旧显示 `23 → 22 → 21 → 2 → 20 → 1 → 3` |
| `/tags/literature` | 显示 ID 为 `1、4、5、6、8、9、12` 的七本书 |
| `/tags/history` | 显示《显戮与隐诛》《水门事件》，两本书均可打开本站详情 |
| `/tags/missing` | 返回 HTTP 404，显示「找不到这个标签」 |

同分图书按 ID 升序排列。分别从首页封面、书名搜索结果和科幻列表打开《三体》，确认三个入口均指向 `/books/1`。

## 打包并独立启动

先按 Ctrl+C 停止开发应用。在同一个终端的 `backend` 目录保留上面的 JDK 和 Maven 缓存设置。先执行打包命令，看到 `BUILD SUCCESS` 后再执行 `java -jar`。

Windows PowerShell

```powershell
.\mvnw.cmd "-Dmaven.repo.local=$env:MAVEN_USER_HOME\repository" package
java -jar target/book-demo-0.1.0-SNAPSHOT.jar
```

macOS

```bash
./mvnw "-Dmaven.repo.local=$MAVEN_USER_HOME/repository" package
java -jar target/book-demo-0.1.0-SNAPSHOT.jar
```

再次打开 <http://localhost:8080/> 和 <http://localhost:8080/css/style.css>，确认打包后的应用能显示首页和样式。验证完按 Ctrl+C 停止应用。
