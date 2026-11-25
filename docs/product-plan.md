# Gumdrop — 产品规划

> 本文是产品决策记录，不是功能清单。每条决策都写明「为什么」，以及「为什么不」。

## 1. 定位

**Gumdrop 是「写作者的个人博客主题」，不是通用主题。**

竞品不是 PaperMod，是「一个想要这个观感的人，找不到别的东西」。因此：

- **护城河是品味与克制，不是功能数量。** 版本号涨得慢一点没关系，材料做错一点就完了。
- **成功标准**：想换这个皮肤的人，两分钟内装好，然后一次都没撞到墙。
- **失败模式**：变成「圆角 PaperMod」。每一个新功能都要能通过一道追问——**它让窗口隐喻更强，还是更弱？**

## 2. 竞品面（PaperMod 作为功能基线）

PaperMod 有而我们没有的：`_markup/render-image`、i18n（40+ 语言）、OpenGraph / Twitter Card / Schema.org、
多作者、封面图、面包屑、相关文章、归档页、分享按钮、搜索、暗色模式、`robots.txt` / `rss.xml` / `llms.txt` 模板、
`extend_head` / `extend_footer` 扩展点、短代码（figure / collapse / video…）。

**我们不追平。** 我们要追平的是「一个主题不做到就会被认为业余」的那一层，然后在观感上赢。

## 3. 分层决策

### Tier 0 — 不可协商（缺一条就是业余）

| # | 缺口 | 为什么不能忍 |
|---|---|---|
| 1 | 无图片渲染钩子 | Markdown 图片撑破 68ch 栏宽，无 `loading=lazy`，无宽高（CLS），无图注，无 srcset。一个阅读主题在图片上崩掉就是崩掉。 |
| 2 | 无链接渲染钩子 | 外链没有 `rel="noopener"`，没有外链标记，没有样式。 |
| 3 | 无 i18n | 12 处硬编码英文 + 5 处硬编码 aria-label。挡掉所有非英语博客，是最大的受众限制。 |
| 4 | 无 `og:image` | 分享到 X / 飞书 / Slack 只有一行灰字。这是分享能力上最大的洞。 |
| 5 | 无 JSON-LD | 没有 Article / BlogPosting 结构化数据，永远进不了富结果。 |
| 6 | 无 figure 短代码 | `reading.css` 里写了 `figure` / `figcaption` 样式，但 Hugo 内置 figure 不吐主题的 class——那是死 CSS。 |
| 7 | 无标题锚点 | 长文无法深链到小节。纯 HTML/CSS 就能做。 |

### Tier 1 — 让它「优秀」而不只是「正确」

| # | 功能 | 产品理由 |
|---|---|---|
| 8 | **Graphite 外观** | Aqua 真实存在的备用外观叫 *Graphite*（系统偏好设置 → 外观）：同一套 UI，蓝色配件去饱和成灰。品牌正统、成本极低（换 token）、并且在不违反「无暗色模式」誓言的前提下给了第二种观感。**这是本主题的招牌定制项。** |
| 9 | **归档页** | 无 JS 前提下对「搜索」的诚实回答。按年份分组的一列行，正是人们说「搜索」时真正想要的东西。 |
| 10 | **相关文章** | Hugo 原生 `site.RegularPages.Related`。把读者留在窗口里。 |
| 11 | **面包屑** | 有多section 的站点的兜底导航。 |
| 12 | **语言切换 + hreflang** | 是 #3 的配套。有 i18n 没切换器 = 做一半。 |
| 13 | **打印样式** | 一个以排版为卖点的主题，打印出来像一份备忘录，是真实的愉悦感，约 40 行 CSS。 |
| 14 | **`extend_head` / `extend_footer` 钩子** | 每个主题用户都需要、每个主题作者都忘掉的东西：一个加自己的统计/字体/脚本而不 fork 的位置。**这一条恰好也化解了我们拒绝 JS 的立场**——要脚本的人有地方放。 |

### Tier 2 — 明确拒绝（并写进 README 的理由）

| 拒绝 | 理由 |
|---|---|
| 搜索（Fuse.js / Pagefind） | 要 JS。用归档页替代，并把这个取舍写清楚，而不是假装没这回事。 |
| 暗色模式 | 这个 Aqua 里没有暗色模式。答案是 Graphite，不是 dark。 |
| 评论、统计 | 第三方组件，要 JS。走 extend 钩子，主题不挡路。 |
| webfont | 系统字体栈就是全部产品逻辑。 |
| 列表里的封面图 | 列表要可扫读，封面会破坏行隐喻。**但** front matter 里的封面图仍然支持——那是元数据（og:image），不是版面。 |

## 4. 执行：文件所有权矩阵

按**文件**切分，不按主题切分，保证并行无冲突。

| 子任务 | 独占写入 | 内容 |
|---|---|---|
| **A 内容渲染** | `layouts/_markup/render-image.html`、`render-link.html`、`render-heading.html`（新建）<br>`layouts/_shortcodes/figure.html`（新建）<br>`assets/css/reading.css`（仅追加） | Markdown 管线：图片、外链、标题锚点、figure |
| **B 元数据** | `layouts/_partials/opengraph.html`、`schema.html`、`hreflang.html`（新建）<br>`layouts/_partials/head.html` | OG / JSON-LD / Twitter Card / hreflang / og:image |
| **C 本地化** | `i18n/*.yaml`（新建）<br>`layouts/baseof.html`、`404.html`、`section.html`、`term.html`、`taxonomy.html`、`home.html`<br>`_partials/`：`pagination`、`toc`、`traffic-lights`、`site-header`、`footer`、`post-row` | 12 处文案 + 5 处 aria-label 全部走 `i18n` |
| **D 外观** | `assets/css/tokens.css`、`assets/css/chrome.css` | Graphite：蓝色渐变 stop 抽成 token，再加一组覆盖 |
| **E 页面** | `layouts/archive.html`（新建）<br>`_partials/related.html`、`breadcrumbs.html`（新建）<br>`layouts/page.html` | 归档、相关文章、面包屑 |
| **我（负责人）** | `i18n/en.yaml`（契约）、集成、验收 | 定义接口，最后合流验收 |

## 5. 接口契约（由负责人预先定死，子任务不得各自发明）

### 5.1 i18n 键
唯一事实来源是 `i18n/en.yaml`。子任务只能引用其中已有的键，不得自行新增或改名；
确需新增时必须在交付说明里提出，由负责人统一加入。

### 5.2 外观属性
`baseof.html` 的 `<html>` 必须携带：

```html
data-appearance="{{ site.Params.appearance | default "aqua" }}"
```

`tokens.css` 在 `[data-appearance="graphite"]` 下覆盖强调色一组 token；
`aqua` 是默认值，什么都不用写。**没有运行时切换开关**——那是站点所有者的选择，
不是访客的开关，所以不需要 JS。

### 5.3 部分模板签名
- `figure.html` 短代码参数：`src`、`alt`、`caption`、`class`、`link`、`width`、`height`
- `related.html`：传入 page，读 `site.Config.Services.Related`
- `breadcrumbs.html`：传入 page，只在层级 > 1 时渲染

## 6. 验收门（合并前必须全绿）

1. `cd exampleSite && hugo -d /tmp/build-<name> --quiet` 零错误零警告
2. 裸站可跑：`hugo new site` + theme，无 params 无 content 不崩
3. 每处新增文案都在 `i18n/en.yaml` 里有键
4. 无 JS、无 webfont、无对外请求（新增的只有 `<meta>` 与 `<link rel=alternate>`）
5. 新 CSS 只用 `--gd-*` token，不出现字面颜色（渐变 stop 例外，须登记在 tokens.css）
