import { getCollection } from 'astro:content';

export interface LinkedItem {
  id: string;
  type: 'argument' | 'article';
  slug: string;
  title: string;
  area: string;
  href: string;
}

export interface LinkIndex {
  outgoing: Map<string, LinkedItem[]>;
  incoming: Map<string, LinkedItem[]>;
}

function extractInternalLinks(markdown: string): string[] {
  const found: string[] = [];
  const regex = /\]\((\/(?:articles|arguments)\/[a-z0-9-]+)(?:[#?][^)]*)?\)/gi;
  let match: RegExpExecArray | null;
  while ((match = regex.exec(markdown)) !== null) {
    found.push(match[1].toLowerCase());
  }
  return found;
}

function hrefToId(href: string): string | null {
  const clean = href.replace(/\/$/, '').split('#')[0].split('?')[0];
  if (clean.startsWith('/arguments/')) return `argument:${clean.slice('/arguments/'.length)}`;
  if (clean.startsWith('/articles/')) return `article:${clean.slice('/articles/'.length)}`;
  return null;
}

let cachedPromise: Promise<LinkIndex> | null = null;

// Cached per build so Astro doesn't recompute links 300+ times across every static page!
export function buildKnowledgeGraph(): Promise<LinkIndex> {
  if (cachedPromise) return cachedPromise;
  cachedPromise = computeLinks();
  return cachedPromise;
}

async function computeLinks(): Promise<LinkIndex> {
  const [args, articles] = await Promise.all([
    getCollection('arguments'),
    getCollection('articles'),
  ]);

  const nodeMap = new Map<string, LinkedItem>();

  for (const a of args) {
    const id = `argument:${a.id}`;
    nodeMap.set(id, {
      id,
      type: 'argument',
      slug: a.id,
      title: a.data.title,
      area: a.data.area,
      href: `/arguments/${a.id}`,
    });
  }

  for (const t of articles) {
    const id = `article:${t.id}`;
    nodeMap.set(id, {
      id,
      type: 'article',
      slug: t.id,
      title: t.data.title,
      area: t.data.area,
      href: `/articles/${t.id}`,
    });
  }

  const edgeKeys = new Set<string>();
  const outgoing = new Map<string, LinkedItem[]>();
  const incoming = new Map<string, LinkedItem[]>();
  for (const id of nodeMap.keys()) {
    outgoing.set(id, []);
    incoming.set(id, []);
  }

  function addEdge(sourceId: string, targetId: string) {
    if (sourceId === targetId) return;
    const src = nodeMap.get(sourceId);
    const dst = nodeMap.get(targetId);
    if (!src || !dst) return;
    const key = `${sourceId}->${targetId}`;
    if (edgeKeys.has(key)) return;
    edgeKeys.add(key);
    outgoing.get(sourceId)!.push(dst);
    incoming.get(targetId)!.push(src);
  }

  for (const a of args) {
    const sourceId = `argument:${a.id}`;
    for (const slug of a.data.relatedArticles) addEdge(sourceId, `article:${slug}`);
    for (const slug of a.data.relatedArguments) addEdge(sourceId, `argument:${slug}`);
    for (const p of a.data.premises) {
      for (const link of p.links) {
        const target = hrefToId(link.href);
        if (target) addEdge(sourceId, target);
      }
    }
    for (const href of extractInternalLinks(a.body ?? '')) {
      const target = hrefToId(href);
      if (target) addEdge(sourceId, target);
    }
  }

  for (const t of articles) {
    const sourceId = `article:${t.id}`;
    for (const slug of t.data.relatedArticles) addEdge(sourceId, `article:${slug}`);
    for (const slug of t.data.relatedArguments) addEdge(sourceId, `argument:${slug}`);
    for (const href of extractInternalLinks(t.body ?? '')) {
      const target = hrefToId(href);
      if (target) addEdge(sourceId, target);
    }
  }

  return { outgoing, incoming };
}
