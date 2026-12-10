import { defineConfig, loadEnv } from 'vite'
import react from '@vitejs/plugin-react'
import fs from 'node:fs'
import { PROGRAMMES, brandFor } from './src/programmes.js'

// Each programme's site is the same code built with VITE_PROGRAMME set
// (see src/programmes.js). This gives that site its own page title, link
// preview text and home-screen app name. Critical Care (the default) keeps the
// original index.html and manifest.json untouched.
function programmeBranding(id) {
  const p = PROGRAMMES[id]
  if (!p || id === 'ccn') return null
  const app = `${p.short} Prep Pro`
  const manifestName = `manifest-${id}.json`
  const color = brandFor(id).main
  const icons = [192, 512].map(n => ({ src: `/icons/icon-${id}-${n}.png`, sizes: `${n}x${n}`, type: 'image/png', purpose: 'any maskable' }))
  return {
    name: 'programme-branding',
    transformIndexHtml(html) {
      return html
        .replace(/<title>[^<]*<\/title>/, `<title>${app} — ${p.name} exam prep</title>`)
        .replace(/(name="apple-mobile-web-app-title" content=")[^"]*/, `$1${p.short} Prep`)
        .replace(/(property="og:site_name" content=")[^"]*/, `$1${app}`)
        .replace(/(property="og:title" content=")[^"]*/, `$1${app} — pass your ${p.name} council exam with confidence`)
        .replace(/(name="description" content=")[^"]*/, `$1The study app for ${p.name} students in Nigeria: exam-style questions with explanations, mock exams and daily practice. Start free.`)
        .replace(/(property="og:description" content=")[^"]*/, `$1Questions with explanations, mock exams and daily practice for ${p.name} students. Start free.`)
        .replace('href="/manifest.json"', `href="/${manifestName}"`)
        .replace(/(name="theme-color" content=")[^"]*/, `$1${color}`)
        .replace('href="/favicon.svg"', `href="/icons/favicon-${id}.svg"`)
        .replace('href="/icons/icon-192.png"', `href="/icons/icon-${id}-192.png"`)
    },
    generateBundle() {
      const base = JSON.parse(fs.readFileSync('public/manifest.json', 'utf8'))
      const manifest = { ...base, name: app, short_name: `${p.short} Prep`, description: `Questions, mock exams and daily practice for ${p.name} students.`, theme_color: color, icons }
      this.emitFile({ type: 'asset', fileName: manifestName, source: JSON.stringify(manifest, null, 2) })
    },
  }
}

// https://vite.dev/config/
export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')
  const programme = String(env.VITE_PROGRAMME || 'ccn').trim().toLowerCase()
  return {
    plugins: [react(), programmeBranding(programme)].filter(Boolean),
    build: {
      // Vite's default only supports Safari/iOS 16.4+, which left older iPads and
      // iPhones on a blank screen. Compile down so iOS 14+ can run the app.
      target: ['es2019', 'safari14', 'ios14', 'chrome87', 'firefox78', 'edge88'],
    },
  }
})
