import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://yotalks.github.io',
  markdown: {
    shikiConfig: {
      theme: 'github-dark-default',
    },
  },
});
