import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';

function clip(text: string, max = 165): string {
  const clean = text.replace(/\s+/g, ' ').trim();
  if (clean.length <= max) return clean;
  return clean.slice(0, max).replace(/\s+\S*$/, '') + '…';
}

export const GET: APIRoute = async () => {
  const [args, articles] = await Promise.all([
    getCollection('arguments'),
    getCollection('articles'),
  ]);

  // Compact schema (zero duplicate text) to keep payload small and fast
  const items = [
    ...args.map((a) => ({
      t: 'argument',
      n: a.data.title,
      a: a.data.area,
      s: clip(a.data.summary, 180),
      h: `/arguments/${a.id}`,
      k: a.data.premises.map((p) => p.text).join(' ').slice(0, 260),
    })),
    ...articles.map((t) => ({
      t: 'article',
      n: t.data.title,
      a: t.data.area,
      s: clip(t.data.bottomLine, 165),
      h: `/articles/${t.id}`,
      k: t.data.tags.join(' '),
    })),
  ];

  return new Response(JSON.stringify(items), {
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
  });
};
