#import "pkg/tufted/tufted.typ"

#let external-link(url, body) = html.a(
  href: url,
  rel: "noopener",
  target: "_blank",
)[#body]

#let template = tufted.tufted-web.with(
  // 你可以在 header-links 中修改网站上方的导航栏都包含哪些页面
  // 例如，如果你想添加一个 Entry 页，你需要添加 `"/Entry/": "Entry"`
  // 然后在 `content/` 路径中新建 `Entry/`路径，在其中添加 `index.typ` 作为 Entry 页的内容
  header-links: (
    "/": "Home",
    "/Docs/": "Docs",
    "/Blog/": "Blog",
    "/CV": "CV",
  ),
  lang: "zh",
  title: "Tufted Blog Template", // 你的网站在浏览器中显示的标题

  // 自定义 head 元素（使用 typed HTML）
  head-elements: (
    html.link(rel: "icon", href: "/assets/favicon.ico"),
  ),

  // 自定义 footer 脚本（例如分析工具）
  footer-elements: (
    html.p[
      © 2026 tufted Powered by #external-link("https://github.com/Yousa-Mirage/Tufted-Blog-Template")[Tufted]
    ],
    // Cloudflare Analytics 示例
    html.elem(
      "script",
      attrs: (
        defer: "",
        src: "https://static.cloudflareinsights.com/beacon.min.js",
        "data-cf-beacon": "{\"token\": \"my-token\"}",
      ),
    ),
  ),
)
