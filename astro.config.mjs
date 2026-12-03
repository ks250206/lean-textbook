import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
const pages = process.env.GITHUB_PAGES === 'true';
const base = pages ? '/lean-textbook' : '';

export default defineConfig({
  ...(pages ? { site: 'https://ks250206.github.io', base } : {}),
  trailingSlash: 'always',
  integrations: [starlight({
    title: 'Lean 4 実践リファレンス',
    favicon: '/mark.svg',
    defaultLocale: 'root',
    locales: { root: { label: '日本語', lang: 'ja' } },
    customCss: ['./src/styles/book.css'],
    sidebar: [
      { label: 'はじめに', items: [{label:'読み方',link:'/'}, { label:'環境を用意する',link:'/start/setup/' }] },
      { label: 'Ⅰ · プログラミング', autogenerate: { directory: 'language' } },
      { label: 'Ⅱ · 証明', autogenerate: { directory: 'proof' } },
      { label: 'Ⅲ · 仕様検証', autogenerate: { directory: 'verification' } },
      { label: 'Ⅳ · 実践プロジェクト', autogenerate: { directory: 'projects' } },
      { label: '付録', autogenerate: { directory: 'reference' } },
    ],
  })],
});
