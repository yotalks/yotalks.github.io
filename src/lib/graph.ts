import { getCollection } from 'astro:content';

export interface GraphNode {
  id: string; // e.g., "argument:name-the-trait" or "article:ldl-and-heart-disease"
  type: 'argument' | 'article';
  slug: string;
  title: string;
  area: string;
  href: string;
  summary: string;
  confidence?: number;
  premiseCount?: number;
}

export interface GraphEdge {
  source: string;
  target: string;
}

export interface KnowledgeGraph {
  nodes: GraphNode[];
  edges: GraphEdge[];
  nodeMap: Map<string, GraphNode>;
  outgoing: Map<string, GraphNode[]>;
  incoming: Map<string, GraphNode[]>;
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
  if (clean.startsWith('/arguments/')) {
    return `argument:${clean.slice('/arguments/'.length)}`;
  }
  if (clean.startsWith('/articles/')) {
    return `article:${clean.slice('/articles/'.length)}`;
  }
  return null;
}

export async function buildKnowledgeGraph(): Promise<KnowledgeGraph> {
  const [args, articles] = await Promise.all([
    getCollection('arguments'),
    getCollection('articles'),
  ]);

  const nodes: GraphNode[] = [];
  const nodeMap = new Map<string, GraphNode>();

  for (const a of args) {
    const node: GraphNode = {
      id: `argument:${a.id}`,
      type: 'argument',
      slug: a.id,
      title: a.data.title,
      area: a.data.area,
      href: `/arguments/${a.id}`,
      summary: a.data.summary,
      confidence: a.data.confidence,
      premiseCount: a.data.premises.length,
    };
    nodes.push(node);
    nodeMap.set(node.id, node);
  }

  for (const t of articles) {
    const node: GraphNode = {
      id: `article:${t.id}`,
      type: 'article',
      slug: t.id,
      title: t.data.title,
      area: t.data.area,
      href: `/articles/${t.id}`,
      summary: t.data.bottomLine,
    };
    nodes.push(node);
    nodeMap.set(node.id, node);
  }

  const edgeKeys = new Set<string>();
  const edges: GraphEdge[] = [];

  function addEdge(sourceId: string, targetId: string) {
    if (sourceId === targetId) return;
    if (!nodeMap.has(sourceId) || !nodeMap.has(targetId)) return;
    const key = `${sourceId}->${targetId}`;
    if (edgeKeys.has(key)) return;
    edgeKeys.add(key);
    edges.push({ source: sourceId, target: targetId });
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

  const outgoing = new Map<string, GraphNode[]>();
  const incoming = new Map<string, GraphNode[]>();
  for (const n of nodes) {
    outgoing.set(n.id, []);
    incoming.set(n.id, []);
  }
  for (const e of edges) {
    const src = nodeMap.get(e.source);
    const dst = nodeMap.get(e.target);
    if (src && dst) {
      outgoing.get(e.source)!.push(dst);
      incoming.get(e.target)!.push(src);
    }
  }

  return { nodes, edges, nodeMap, outgoing, incoming };
}

export function getLocalSubgraph(graph: KnowledgeGraph, focusId: string, maxNeighbors = 14) {
  const neighbors = new Set<string>();
  for (const e of graph.edges) {
    if (e.source === focusId) neighbors.add(e.target);
    if (e.target === focusId) neighbors.add(e.source);
  }
  // Prioritize arguments first, then highest-degree articles so dense hubs stay readable
  const rankedNeighbors = [...neighbors]
    .map((id) => graph.nodeMap.get(id)!)
    .filter(Boolean)
    .sort((a, b) => {
      if (a.type !== b.type) return a.type === 'argument' ? -1 : 1;
      const degA = (graph.outgoing.get(a.id)?.length ?? 0) + (graph.incoming.get(a.id)?.length ?? 0);
      const degB = (graph.outgoing.get(b.id)?.length ?? 0) + (graph.incoming.get(b.id)?.length ?? 0);
      return degB - degA;
    })
    .slice(0, maxNeighbors);

  const keepIds = new Set<string>([focusId, ...rankedNeighbors.map((n) => n.id)]);
  const nodes = graph.nodes.filter((n) => keepIds.has(n.id));
  const edges = graph.edges.filter((e) => keepIds.has(e.source) && keepIds.has(e.target));
  return { nodes, edges };
}
