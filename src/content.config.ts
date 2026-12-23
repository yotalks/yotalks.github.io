import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

export const AREAS = [
  'Exercise Science',
  'Nutrition & Health',
  'Ethics & Society',
  'Philosophy & Science',
  'Research Methods',
] as const;

const areaSchema = z.enum(AREAS);

const argumentCollection = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/arguments' }),
  schema: z.object({
    title: z.string(),
    area: areaSchema,
    summary: z.string(),
    confidence: z.number().int().min(1).max(10),
    proofUrl: z.string().url().optional(),
    definitions: z
      .array(
        z.object({
          symbol: z.string(),
          meaning: z.string(),
        })
      )
      .default([]),
    premises: z.array(
      z.object({
        label: z.string(),
        text: z.string(),
        formal: z.string().optional(),
        links: z
          .array(
            z.object({
              title: z.string(),
              href: z.string(),
            })
          )
          .default([]),
      })
    ),
    conclusion: z.object({
      label: z.string().default('C'),
      text: z.string(),
      formal: z.string().optional(),
    }),
    buildsOn: z.array(z.string()).default([]),
    entails: z.array(z.string()).default([]),
    relatedArticles: z.array(z.string()).default([]),
    relatedArguments: z.array(z.string()).default([]),
  }),
});

const articleCollection = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/articles' }),
  schema: z.object({
    title: z.string(),
    area: areaSchema,
    subtopic: z.string().optional(),
    bottomLine: z.string(),
    tags: z.array(z.string()).default([]),
    buildsOn: z.array(z.string()).default([]),
    entails: z.array(z.string()).default([]),
    relatedArticles: z.array(z.string()).default([]),
    relatedArguments: z.array(z.string()).default([]),
  }),
});

export const collections = {
  arguments: argumentCollection,
  articles: articleCollection,
};
