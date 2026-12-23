import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';

export const GET: APIRoute = async () => {
  const [args, articles] = await Promise.all([
    getCollection('arguments'),
    getCollection('articles'),
  ]);

  const items = [
    ...args.map((a) => ({
      type: 'argument',
      title: a.data.title,
      area: a.data.area,
      summary: a.data.summary,
      href: `/arguments/${a.id}`,
      searchText: [
        a.data.title,
        a.data.area,
        a.data.summary,
        ...a.data.premises.map((p) => p.text),
        a.data.conclusion.text,
      ]
        .join(' ')
        .toLowerCase(),
    })),
    ...articles.map((t) => ({
      type: 'article',
      title: t.data.title,
      area: t.data.area,
      summary: t.data.bottomLine,
      href: `/articles/${t.id}`,
      searchText: [
        t.data.title,
        t.data.area,
        t.data.bottomLine,
        ...t.data.tags,
      ]
        .join(' ')
        .toLowerCase(),
    })),
  ];

  return new Response(JSON.stringify(items), {
    headers: { 'Content-Type': 'application/json' },
  });
};
