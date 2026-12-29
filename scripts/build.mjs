import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import matter from 'gray-matter';
import { marked } from 'marked';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, '..');
const DIST = path.join(ROOT, 'dist');
const PUBLIC_DIR = path.join(ROOT, 'public');
const ARTICLES_DIR = path.join(ROOT, 'src', 'content', 'articles');
const ARGUMENTS_DIR = path.join(ROOT, 'src', 'content', 'arguments');
const SITE_JSON_PATH = path.join(ROOT, 'src', 'data', 'site.json');
const SITE_ORIGIN = 'https://yotalks.github.io';

function slugifyHeading(text) {
  return String(text || '')
    .replace(/<[^>]+>/g, '')
    .toLowerCase()
    .replace(/['’]/g, '')
    .replace(/[^a-z0-9\s-]/g, '')
    .trim()
    .replace(/\s+/g, '-')
    .replace(/-+/g, '-');
}

function renderMarkdown(md) {
  const headings = [];
  const usedSlugs = new Map();
  const renderer = new marked.Renderer();

  renderer.heading = ({ tokens, depth }) => {
    const html = renderer.parser.parseInline(tokens);
    const plain = html.replace(/<[^>]+>/g, '').trim();
    const base = slugifyHeading(plain) || 'section';
    const count = usedSlugs.get(base) || 0;
    usedSlugs.set(base, count + 1);
    const slug = count === 0 ? base : `${base}-${count}`;
    headings.push({ depth, slug, text: plain });
    return `<h${depth} id="${slug}">${html}</h${depth}>\n`;
  };

  renderer.link = ({ href, title, tokens }) => {
    const text = renderer.parser.parseInline(tokens);
    const safeHref = href || '#';
    const isExternal = /^https?:\/\//i.test(safeHref);
    const attrs = isExternal ? ' target="_blank" rel="noopener noreferrer"' : '';
    const titleAttr = title ? ` title="${escapeAttr(title)}"` : '';
    return `<a href="${escapeAttr(safeHref)}"${titleAttr}${attrs}>${text}</a>`;
  };

  const bodyHtml = marked.parse(md || '', {
    renderer,
    gfm: true,
    breaks: false,
  });

  return { bodyHtml, headings };
}

function escapeAttr(s) {
  return String(s || '')
    .replace(/&/g, '&amp;')
    .replace(/"/g, '&quot;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
}

function escapeHtml(s) {
  return String(s || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
}

function htmlShell({ title, description, canonicalPath, siteName, buildHash }) {
  const canonicalUrl = `${SITE_ORIGIN}${canonicalPath}`;
  const ogImageUrl = `${SITE_ORIGIN}/og-image.jpg`;
  const v = buildHash ? `?v=${buildHash}` : '';
  return `<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="color-scheme" content="dark light" />
    <meta name="description" content="${escapeAttr(description)}" />
    <link rel="canonical" href="${escapeAttr(canonicalUrl)}" />
    <meta property="og:site_name" content="${escapeAttr(siteName)}" />
    <meta property="og:title" content="${escapeAttr(title)}" />
    <meta property="og:description" content="${escapeAttr(description)}" />
    <meta property="og:type" content="website" />
    <meta property="og:url" content="${escapeAttr(canonicalUrl)}" />
    <meta property="og:image" content="${escapeAttr(ogImageUrl)}" />
    <meta name="twitter:card" content="summary" />
    <meta name="twitter:title" content="${escapeAttr(title)}" />
    <meta name="twitter:description" content="${escapeAttr(description)}" />
    <meta name="twitter:image" content="${escapeAttr(ogImageUrl)}" />
    <link rel="icon" type="image/jpeg" href="/logo.jpg" />
    <title>${escapeHtml(title)}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&display=swap"
      rel="stylesheet"
    />
    <link rel="stylesheet" href="/styles.css${v}" />
    <script>
      (function () {
        if (localStorage.getItem('yo-theme') === 'light') {
          document.documentElement.setAttribute('data-theme', 'light');
        }
      })();
    </script>
  </head>
  <body>
    <div id="elm-root"></div>
    <script src="/app.js${v}"></script>
    <script>
      (function () {
        if (!customElements.get('yo-prose')) {
          customElements.define('yo-prose', class extends HTMLElement {
            set content(val) {
              if (this._content !== val) {
                this._content = val;
                this.innerHTML = val || '';
              }
            }
          });
        }

        var isLight = document.documentElement.getAttribute('data-theme') === 'light';
        var savedArticlesView = localStorage.getItem('yo-articles-view') || 'list';
        var app = Elm.Main.init({
          flags: {
            theme: isLight ? 'light' : 'dark',
            articlesView: savedArticlesView,
            width: window.innerWidth || 1280,
            height: window.innerHeight || 800,
            buildVersion: '${buildHash || ''}'
          }
        });

        if (app.ports && app.ports.setTheme) {
          app.ports.setTheme.subscribe(function (theme) {
            if (theme === 'light') {
              document.documentElement.setAttribute('data-theme', 'light');
              localStorage.setItem('yo-theme', 'light');
            } else {
              document.documentElement.removeAttribute('data-theme');
              localStorage.setItem('yo-theme', 'dark');
            }
          });
        }

        if (app.ports && app.ports.saveArticlesView) {
          app.ports.saveArticlesView.subscribe(function (mode) {
            localStorage.setItem('yo-articles-view', mode);
          });
        }

        if (app.ports && app.ports.scrollToId) {
          app.ports.scrollToId.subscribe(function (id) {
            if (!id) {
              window.scrollTo(0, 0);
              document.documentElement.scrollTop = 0;
              document.body.scrollTop = 0;
              requestAnimationFrame(function () {
                window.scrollTo(0, 0);
                document.documentElement.scrollTop = 0;
                document.body.scrollTop = 0;
              });
              return;
            }
            requestAnimationFrame(function () {
              var el = document.getElementById(id);
              if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' });
            });
          });
        }

        // Prevent "/" or Ctrl/Cmd+K from leaking into inputs or triggering browser find bar
        document.addEventListener('keydown', function (e) {
          var tag = (e.target && e.target.tagName) ? e.target.tagName : '';
          var isEditable = tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT';
          if ((e.ctrlKey || e.metaKey) && (e.key === 'k' || e.key === 'K')) {
            e.preventDefault();
          } else if (e.key === '/' && !isEditable && !e.ctrlKey && !e.metaKey && !e.altKey) {
            e.preventDefault();
          }
        }, true);

        if (app.ports && app.ports.focusElement) {
          app.ports.focusElement.subscribe(function (id) {
            requestAnimationFrame(function () {
              var el = document.getElementById(id);
              if (el) el.focus();
            });
          });
        }

        // Intercept internal links rendered inside Markdown prose for zero-reload Elm navigation
        document.addEventListener('click', function (e) {
          if (e.defaultPrevented || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || e.button !== 0) return;
          var a = e.target && e.target.closest ? e.target.closest('.prose a[href]') : null;
          if (!a) return;
          var href = a.getAttribute('href') || '';
          if (href.startsWith('/')) {
            e.preventDefault();
            if (app.ports && app.ports.navigateInternal) {
              app.ports.navigateInternal.send(href);
            } else {
              window.location.href = href;
            }
          }
        });
      })();
    </script>
  </body>
</html>
`;
}

function writePage(relPath, html) {
  const full = path.join(DIST, relPath);
  fs.mkdirSync(path.dirname(full), { recursive: true });
  fs.writeFileSync(full, html, 'utf8');
}

function main() {
  const t0 = Date.now();
  fs.rmSync(DIST, { recursive: true, force: true });
  fs.mkdirSync(DIST, { recursive: true });

  // 1. Copy public/ assets
  if (fs.existsSync(PUBLIC_DIR)) {
    fs.cpSync(PUBLIC_DIR, DIST, { recursive: true });
  }

  // 2. Load site.json
  const site = JSON.parse(fs.readFileSync(SITE_JSON_PATH, 'utf8'));

  // 3. Load and parse all articles
  const articleFiles = fs
    .readdirSync(ARTICLES_DIR)
    .filter((f) => f.endsWith('.md'))
    .sort();

  const articles = [];
  const articleBodies = new Map();
  const articleMetaById = new Map();

  for (const file of articleFiles) {
    const id = file.replace(/\.md$/, '');
    const raw = fs.readFileSync(path.join(ARTICLES_DIR, file), 'utf8');
    const parsed = matter(raw);
    const data = parsed.data || {};
    const body = (parsed.content || '').trim();
    const words = body ? body.split(/\s+/).filter(Boolean).length : 0;
    const mins = Math.max(1, Math.round(words / 220));
    const { bodyHtml, headings } = renderMarkdown(body);

    const art = {
      id,
      title: String(data.title || id),
      area: String(data.area || 'General'),
      subtopic: data.subtopic ? String(data.subtopic) : '',
      section: data.section ? String(data.section) : '',
      bottomLine: String(data.bottomLine || ''),
      tags: Array.isArray(data.tags) ? data.tags.map(String) : [],
      mins,
      relatedArticles: Array.isArray(data.relatedArticles) ? data.relatedArticles.map(String) : [],
      relatedArguments: Array.isArray(data.relatedArguments) ? data.relatedArguments.map(String) : [],
      rawBody: body,
    };
    articles.push(art);
    articleMetaById.set(id, art);
    articleBodies.set(id, { id, bodyHtml, headings });
  }

  // 4. Load and parse all arguments
  const argFiles = fs
    .readdirSync(ARGUMENTS_DIR)
    .filter((f) => f.endsWith('.md'))
    .sort();

  const args = [];
  const argById = new Map();

  for (const file of argFiles) {
    const id = file.replace(/\.md$/, '');
    const raw = fs.readFileSync(path.join(ARGUMENTS_DIR, file), 'utf8');
    const parsed = matter(raw);
    const data = parsed.data || {};
    const body = (parsed.content || '').trim();
    const { bodyHtml } = body ? renderMarkdown(body) : { bodyHtml: '' };

    const arg = {
      id,
      title: String(data.title || id),
      area: String(data.area || 'General'),
      summary: String(data.summary || ''),
      confidence: Number(data.confidence ?? 8),
      definitions: Array.isArray(data.definitions)
        ? data.definitions.map((d) => ({
            symbol: String(d.symbol || ''),
            meaning: String(d.meaning || ''),
          }))
        : [],
      premises: Array.isArray(data.premises)
        ? data.premises.map((p) => ({
            label: String(p.label || ''),
            text: String(p.text || ''),
            formal: p.formal ? String(p.formal) : '',
            links: Array.isArray(p.links)
              ? p.links.map((l) => ({
                  title: String(l.title || ''),
                  href: String(l.href || ''),
                }))
              : [],
          }))
        : [],
      conclusion: {
        label: String(data.conclusion?.label || 'C'),
        text: String(data.conclusion?.text || ''),
        formal: data.conclusion?.formal ? String(data.conclusion.formal) : '',
      },
      buildsOn: Array.isArray(data.buildsOn) ? data.buildsOn.map(String) : [],
      entails: Array.isArray(data.entails) ? data.entails.map(String) : [],
      relatedArticles: Array.isArray(data.relatedArticles) ? data.relatedArticles.map(String) : [],
      relatedArguments: Array.isArray(data.relatedArguments) ? data.relatedArguments.map(String) : [],
      bodyHtml,
      rawBody: body,
    };
    args.push(arg);
    argById.set(id, arg);
  }

  // 5. Build bidirectional knowledge graph (matching src/lib/graph.ts)
  const nodes = new Map();
  for (const a of args) {
    nodes.set(`argument:${a.id}`, { id: `argument:${a.id}`, slug: a.id, title: a.title, type: 'argument', href: `/arguments/${a.id}` });
  }
  for (const t of articles) {
    nodes.set(`article:${t.id}`, { id: `article:${t.id}`, slug: t.id, title: t.title, type: 'article', href: `/articles/${t.id}` });
  }

  const outgoingMap = new Map();
  const incomingMap = new Map();
  for (const k of nodes.keys()) {
    outgoingMap.set(k, new Set());
    incomingMap.set(k, new Set());
  }

  function addEdge(fromKey, toKey) {
    if (fromKey === toKey) return;
    if (!nodes.has(fromKey) || !nodes.has(toKey)) return;
    outgoingMap.get(fromKey).add(toKey);
    incomingMap.get(toKey).add(fromKey);
  }

  const mdLinkRe = /\]\(\/(arguments|articles)\/([a-z0-9-]+)(?:#[^)]*)?\)/g;

  for (const a of args) {
    const from = `argument:${a.id}`;
    for (const s of a.relatedArticles) addEdge(from, `article:${s}`);
    for (const s of a.relatedArguments) addEdge(from, `argument:${s}`);
    for (const p of a.premises) {
      for (const l of p.links) {
        const m = l.href.match(/^\/(arguments|articles)\/([a-z0-9-]+)/);
        if (m) addEdge(from, `${m[1] === 'arguments' ? 'argument' : 'article'}:${m[2]}`);
      }
    }
    for (const m of a.rawBody.matchAll(mdLinkRe)) {
      addEdge(from, `${m[1] === 'arguments' ? 'argument' : 'article'}:${m[2]}`);
    }
  }

  for (const t of articles) {
    const from = `article:${t.id}`;
    for (const s of t.relatedArticles) addEdge(from, `article:${s}`);
    for (const s of t.relatedArguments) addEdge(from, `argument:${s}`);
    for (const m of t.rawBody.matchAll(mdLinkRe)) {
      addEdge(from, `${m[1] === 'arguments' ? 'argument' : 'article'}:${m[2]}`);
    }
  }

  function toNodeList(set) {
    return [...set]
      .map((k) => nodes.get(k))
      .filter(Boolean)
      .sort((a, b) => a.title.localeCompare(b.title))
      .map(({ title, type, href }) => ({ title, type, href }));
  }

  // 6. Write JSON data payloads
  const dataDir = path.join(DIST, 'data');
  const articlesDataDir = path.join(dataDir, 'articles');
  fs.mkdirSync(articlesDataDir, { recursive: true });

  const siteData = {
    site,
    arguments: args.map((a) => ({
      id: a.id,
      title: a.title,
      area: a.area,
      summary: a.summary,
      confidence: a.confidence,
      definitions: a.definitions,
      premises: a.premises,
      conclusion: a.conclusion,
      buildsOn: a.buildsOn,
      entails: a.entails,
      bodyHtml: a.bodyHtml,
      outgoing: toNodeList(outgoingMap.get(`argument:${a.id}`)),
      incoming: toNodeList(incomingMap.get(`argument:${a.id}`)),
    })),
    articles: articles.map((t) => ({
      id: t.id,
      title: t.title,
      area: t.area,
      subtopic: t.subtopic,
      section: t.section,
      bottomLine: t.bottomLine,
      tags: t.tags,
      mins: t.mins,
      outgoing: toNodeList(outgoingMap.get(`article:${t.id}`)),
      incoming: toNodeList(incomingMap.get(`article:${t.id}`)),
    })),
  };

  fs.writeFileSync(path.join(dataDir, 'site-data.json'), JSON.stringify(siteData), 'utf8');

  for (const [id, payload] of articleBodies.entries()) {
    fs.writeFileSync(path.join(articlesDataDir, `${id}.json`), JSON.stringify(payload), 'utf8');
  }

  // Search index JSON (backwards compatible)
  const searchIndex = [
    ...args.map((a) => ({
      type: 'argument',
      title: a.title,
      href: `/arguments/${a.id}`,
      area: a.area,
      description: a.summary,
    })),
    ...articles.map((t) => ({
      type: 'article',
      title: t.title,
      href: `/articles/${t.id}`,
      area: t.area,
      description: t.bottomLine,
    })),
  ];
  fs.writeFileSync(path.join(DIST, 'search-index.json'), JSON.stringify(searchIndex), 'utf8');

  // 7. Compile Elm app (--optimize)
  const elmBin = process.platform === 'win32' ? 'npx.cmd' : 'npx';
  execSync(`${elmBin} elm make src/elm/Main.elm --optimize --output=dist/app.js`, {
    cwd: ROOT,
    stdio: 'inherit',
  });

  // 7b. Compute deterministic build hash for automatic cache-busting
  const hash = crypto.createHash('sha256');
  hash.update(fs.readFileSync(path.join(DIST, 'app.js')));
  if (fs.existsSync(path.join(DIST, 'styles.css'))) {
    hash.update(fs.readFileSync(path.join(DIST, 'styles.css')));
  }
  hash.update(fs.readFileSync(path.join(dataDir, 'site-data.json')));
  for (const id of [...articleBodies.keys()].sort()) {
    hash.update(fs.readFileSync(path.join(articlesDataDir, `${id}.json`)));
  }
  const buildHash = hash.digest('hex').slice(0, 10);

  // 8. Generate static SEO + clean-URL route shells for GitHub Pages
  const urls = ['/', '/arguments', '/articles'];
  writePage(
    'index.html',
    htmlShell({
      title: `${site.siteName} — Arguments & Articles`,
      description: site.metaDescription,
      canonicalPath: '/',
      siteName: site.siteName,
      buildHash,
    })
  );
  writePage(
    'arguments/index.html',
    htmlShell({
      title: `${site.argumentsTitle} — ${site.siteName}`,
      description: site.argumentsSubtitle,
      canonicalPath: '/arguments',
      siteName: site.siteName,
      buildHash,
    })
  );
  writePage(
    'articles/index.html',
    htmlShell({
      title: `${site.articlesTitle} — ${site.siteName}`,
      description: site.articlesSubtitle,
      canonicalPath: '/articles',
      siteName: site.siteName,
      buildHash,
    })
  );

  for (const a of args) {
    const p = `/arguments/${a.id}`;
    urls.push(p);
    writePage(
      `arguments/${a.id}/index.html`,
      htmlShell({
        title: `${a.title} — ${site.siteName}`,
        description: a.summary,
        canonicalPath: p,
        siteName: site.siteName,
        buildHash,
      })
    );
  }

  for (const t of articles) {
    const p = `/articles/${t.id}`;
    urls.push(p);
    writePage(
      `articles/${t.id}/index.html`,
      htmlShell({
        title: `${t.title} — ${site.siteName}`,
        description: t.bottomLine,
        canonicalPath: p,
        siteName: site.siteName,
        buildHash,
      })
    );
  }

  // SPA fallback 404.html (GitHub Pages serves 404.html for any unknown path)
  writePage(
    '404.html',
    htmlShell({
      title: `Not Found — ${site.siteName}`,
      description: site.metaDescription,
      canonicalPath: '/404',
      siteName: site.siteName,
      buildHash,
    })
  );

  // 9. Sitemap & robots.txt
  const sitemapXml = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls
    .map((u) => `  <url><loc>${SITE_ORIGIN}${u}</loc></url>`)
    .join('\n')}\n</urlset>\n`;
  fs.writeFileSync(path.join(DIST, 'sitemap.xml'), sitemapXml, 'utf8');
  fs.writeFileSync(
    path.join(DIST, 'robots.txt'),
    `User-agent: *\nAllow: /\n\nSitemap: ${SITE_ORIGIN}/sitemap.xml\n`,
    'utf8'
  );
  fs.writeFileSync(path.join(DIST, '.nojekyll'), '', 'utf8');

  const elapsed = ((Date.now() - t0) / 1000).toFixed(2);
  console.log(
    `\nBuilt Elm frontend: ${args.length} arguments, ${articles.length} articles, ${urls.length + 1} HTML routes in ${elapsed}s`
  );
}

main();
