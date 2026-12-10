import { Metadata } from 'next'

// The provider dashboard and its sign-in page are for agency owners only.
// The login page is a client component and cannot export metadata, so the
// noindex lives here and covers every /dashboard page. Not blocked in
// robots.txt on purpose: Google has to crawl a page to see its noindex.
export const metadata: Metadata = {
  robots: { index: false, follow: false },
}

export default function DashboardLayout({ children }: { children: React.ReactNode }) {
  return children
}
