import { MetadataRoute } from 'next'

// AI search crawlers are named on purpose: families now ask ChatGPT,
// Claude, Perplexity and Google's AI answers about GAPP, and these bots
// can only quote pages they are let in to read.
const AI_CRAWLERS = [
  'GPTBot',
  'OAI-SearchBot',
  'ChatGPT-User',
  'ClaudeBot',
  'Claude-SearchBot',
  'Claude-User',
  'PerplexityBot',
  'Perplexity-User',
  'Google-Extended',
  'Applebot-Extended',
  'Bingbot',
]

// '/*_rsc=' blocks Next.js background data files (URLs ending in ?_rsc=...).
// Next preloads one for every link on screen, so when Googlebot renders a
// county page with 150 provider cards it fetches 150 of them. In Search
// Console crawl stats (Sep-Dec 2026) they were 60% of all Googlebot requests
// and HTML pages only 17%, which left ~280 real pages waiting to be crawled.
// They are not pages and the page renders without them.
//
// /claim/ is NOT blocked on purpose. Claim pages carry a noindex tag
// (app/claim/layout.tsx), and Google can only read that tag if it may
// crawl the page. Blocking them here left them stuck in the index as
// "Indexed, though blocked by robots.txt" (Search Console, Dec 2026).
export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: AI_CRAWLERS,
        allow: '/',
        disallow: ['/admin/', '/api/', '/report/', '/*_rsc='],
      },
      {
        userAgent: '*',
        allow: '/',
        disallow: ['/admin/', '/api/', '/report/', '/*_rsc='],
      },
    ],
    sitemap: 'https://www.georgiagapp.com/sitemap.xml',
    host: 'https://www.georgiagapp.com',
  }
}

// Note: llms.txt is served from /public/llms.txt at https://www.georgiagapp.com/llms.txt
