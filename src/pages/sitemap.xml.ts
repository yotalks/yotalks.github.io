import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';

const SITE = 'https://yotalks.github.io';

export const GET: APIRoute = async () => {
  const [args, articles] = await Promise.all([
    getCollection('arguments'),
    getCollection('articles'),
  ]);

  const urls = [
    `${SITE}/`,
    `${SITE}/arguments/`,
    `${SITE}/articles/`,
    ...args.map((a) => `${SITE}/arguments/${a.id}/`),
    ...articles.map((t) => `${SITE}/articles/${t.id}/`),
  ];

  const xml =
    `<?xml version="1.0" encoding="UTF-8"?>\n` +
    `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n` +
    urls.map((u) => `  <url><loc>${u}</loc></url>`).join('\n') +
    `\n</urlset>\n`;

  return new Response(xml, {
    headers: { 'Content-Type': 'application/xml; charset=utf-8' },
  });
};
