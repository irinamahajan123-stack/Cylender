# 📦 Cy-Lend-er Package Information

Complete list of all dependencies and their purposes.

## Core Dependencies

### React Ecosystem
- **react** `18.3.1` - Core React library for building UI
- **react-dom** `18.3.1` - React DOM renderer
- **react-router** `7.13.0` - Client-side routing (Data Router mode)

### TypeScript & Build Tools
- **typescript** (dev) - Static type checking
- **vite** `6.3.5` - Fast build tool and dev server
- **@vitejs/plugin-react** `4.7.0` - React support for Vite

## Styling & UI

### Tailwind CSS
- **tailwindcss** `4.1.12` - Utility-first CSS framework
- **@tailwindcss/vite** `4.1.12` - Tailwind Vite plugin
- **tailwind-merge** `3.2.0` - Merge Tailwind classes intelligently
- **class-variance-authority** `0.7.1` - Variant-based component styling
- **clsx** `2.1.1` - Conditional className utility

### Themes & Design
- **next-themes** `0.4.6` - Dark/light mode management
- **tw-animate-css** `1.3.8` - Additional animations for Tailwind

## UI Components (shadcn/ui)

### Radix UI Primitives
All components from Radix UI for accessible, unstyled base components:

- **@radix-ui/react-accordion** `1.2.3`
- **@radix-ui/react-alert-dialog** `1.1.6`
- **@radix-ui/react-aspect-ratio** `1.1.2`
- **@radix-ui/react-avatar** `1.1.3`
- **@radix-ui/react-checkbox** `1.1.4`
- **@radix-ui/react-collapsible** `1.1.3`
- **@radix-ui/react-context-menu** `2.2.6`
- **@radix-ui/react-dialog** `1.1.6`
- **@radix-ui/react-dropdown-menu** `2.1.6`
- **@radix-ui/react-hover-card** `1.1.6`
- **@radix-ui/react-label** `2.1.2`
- **@radix-ui/react-menubar** `1.1.6`
- **@radix-ui/react-navigation-menu** `1.2.5`
- **@radix-ui/react-popover** `1.1.6`
- **@radix-ui/react-progress** `1.1.2`
- **@radix-ui/react-radio-group** `1.2.3`
- **@radix-ui/react-scroll-area** `1.2.3`
- **@radix-ui/react-select** `2.1.6`
- **@radix-ui/react-separator** `1.1.2`
- **@radix-ui/react-slider** `1.2.3`
- **@radix-ui/react-slot** `1.1.2`
- **@radix-ui/react-switch** `1.1.3`
- **@radix-ui/react-tabs** `1.1.3`
- **@radix-ui/react-toggle** `1.1.2`
- **@radix-ui/react-toggle-group** `1.1.2`
- **@radix-ui/react-tooltip** `1.1.8`

### Additional UI Components
- **cmdk** `1.1.1` - Command menu component
- **vaul** `1.1.2` - Drawer/bottom sheet component

## Icons & Visual Elements

### Icons
- **lucide-react** `0.487.0` - Beautiful, consistent icon set
  - Used for: Navigation, actions, status indicators
  - 1000+ icons available

### Charts & Graphs
- **recharts** `2.15.2` - Composable charting library
  - Used for: Analytics dashboard, earnings graphs, booking trends
  - Built on D3.js

### Carousels
- **embla-carousel-react** `8.6.0` - Lightweight carousel
- **react-slick** `0.31.0` - Carousel component

## Animations & Interactions

### Motion
- **motion** `12.23.24` - Modern animation library (formerly Framer Motion)
  - Used for: Page transitions, micro-interactions, reveals
  - Hardware-accelerated animations

### Drag & Drop
- **react-dnd** `16.0.1` - Drag and drop for React
- **react-dnd-html5-backend** `16.0.1` - HTML5 backend for react-dnd

### Positioning
- **@popperjs/core** `2.11.8` - Tooltip & popover positioning
- **react-popper** `2.3.0` - React wrapper for Popper.js

## Forms & Validation

### Form Management
- **react-hook-form** `7.55.0` - Performant form library
  - Used for: Listing creation, booking forms, profile updates

### Input Components
- **input-otp** `1.4.2` - OTP input component
- **react-day-picker** `8.10.1` - Date picker component
- **date-fns** `3.6.0` - Date utility functions

## Layout & Responsive

### Layout Components
- **react-resizable-panels** `2.1.7` - Resizable split panels
- **react-responsive-masonry** `2.7.1` - Masonry grid layout

## Backend & Data

### Supabase
- **@supabase/supabase-js** `^2.103.2` - Supabase client library
  - Used for: Authentication, database, storage, edge functions

## Notifications & Feedback

### Toast Notifications
- **sonner** `2.0.3` - Beautiful toast notifications
  - Used for: Success messages, errors, confirmations

### Visual Feedback
- **canvas-confetti** `1.9.4` - Celebration confetti effects

## Material UI (Optional/Advanced)

### Material UI Core
- **@mui/material** `7.3.5` - Material Design components
- **@mui/icons-material** `7.3.5` - Material Design icons
- **@emotion/react** `11.14.0` - CSS-in-JS library (peer dependency)
- **@emotion/styled** `11.14.1` - Styled components (peer dependency)

> **Note**: Material UI is included but not actively used. Main UI is built with Tailwind + shadcn/ui.

---

## Development Dependencies

### Build Tools
- **@tailwindcss/vite** `4.1.12` - Tailwind CSS Vite plugin
- **@vitejs/plugin-react** `4.7.0` - React plugin for Vite
- **vite** `6.3.5` - Build tool and dev server
- **postcss** - CSS processor (peer dependency)

---

## Package Sizes (Approximate)

### Large Dependencies (>100KB)
- Material UI: ~500KB (optional)
- Recharts: ~350KB
- Motion: ~150KB
- Radix UI (all): ~400KB
- Lucide Icons: ~100KB

### Medium Dependencies (50-100KB)
- React Router: ~80KB
- Supabase: ~70KB
- React Hook Form: ~60KB

### Small Dependencies (<50KB)
- Most utility libraries: <20KB each

### Total Bundle Size
- **Development**: ~15MB (includes all dev tools)
- **Production** (minified + gzipped): ~300-400KB

---

## Browser Support

### Supported Browsers
- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ Mobile Safari (iOS 14+)
- ✅ Chrome Mobile (Android 5+)

### Required Features
- ES2020+ JavaScript
- CSS Grid & Flexbox
- CSS Custom Properties (CSS Variables)
- Modern DOM APIs

---

## Installation Notes

### Peer Dependencies
Some packages require peer dependencies that are automatically installed:

**Material UI requires:**
- @emotion/react
- @emotion/styled

**React requires:**
- react-dom (same version)

### Version Overrides
The project uses pnpm overrides to ensure Vite version consistency:
```json
"pnpm": {
  "overrides": {
    "vite": "6.3.5"
  }
}
```

---

## Security Considerations

### Regularly Updated Packages
All packages are kept up-to-date for security patches:
- React: Latest stable
- Vite: Latest 6.x
- Tailwind: Latest 4.x
- Supabase: Latest 2.x

### Known Vulnerabilities
Check for vulnerabilities:
```bash
npm audit
```

Fix automatically:
```bash
npm audit fix
```

---

## Performance Optimizations

### Code Splitting
- React Router automatic code splitting
- Lazy loading for heavy components

### Tree Shaking
Vite automatically removes unused code from:
- Lucide Icons (only used icons bundled)
- Lodash (if used)
- Most ES modules

### Asset Optimization
- Images: WebP format recommended
- SVGs: Inlined when small
- Fonts: Subset and preloaded

---

## Alternative Packages

### If Bundle Size is a Concern

**Instead of Material UI:**
- Use only Tailwind + shadcn/ui (already primary)
- Reduces bundle by ~500KB

**Instead of Recharts:**
- Chart.js (~50KB lighter)
- Victory Charts
- D3.js directly (more control, steeper learning)

**Instead of Motion:**
- CSS animations only
- React Spring (similar features)
- anime.js (lighter, more basic)

---

## Future Package Additions

### Recommended for Production

**Analytics:**
- `@vercel/analytics` - Website analytics
- `posthog-js` - Product analytics

**Error Tracking:**
- `@sentry/react` - Error monitoring
- `@sentry/vite-plugin` - Source maps

**SEO:**
- `react-helmet-async` - Meta tags management

**Payments:**
- `@razorpay/razorpay-checkout` - Payment integration
- `stripe` - Alternative payment processor

**Real-time:**
- `socket.io-client` - WebSocket communication
- `pusher-js` - Real-time events

**Maps:**
- `@googlemaps/js-api-loader` - Google Maps
- `@react-google-maps/api` - React wrapper

**Testing:**
- `vitest` - Unit testing
- `@testing-library/react` - Component testing
- `playwright` - E2E testing

---

## Updating Packages

### Check for Updates
```bash
npm outdated
```

### Update All Packages
```bash
npm update
```

### Update Major Versions
```bash
npx npm-check-updates -u
npm install
```

### Test After Updates
Always test thoroughly after major updates:
1. Run build: `npm run build`
2. Test all pages
3. Check console for errors
4. Verify styles and animations

---

## Custom Scripts

Add to `package.json`:

```json
{
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview",
    "type-check": "tsc --noEmit",
    "lint": "eslint src --ext .ts,.tsx",
    "format": "prettier --write src/**/*.{ts,tsx,css}",
    "analyze": "vite-bundle-visualizer"
  }
}
```

---

## License Information

### Open Source Licenses
All dependencies use permissive licenses:
- MIT License (most packages)
- Apache 2.0 (some Google packages)
- BSD (some utility packages)

### Commercial Use
All packages allow commercial use without restrictions.

---

## Support & Documentation

### Package Documentation
- React: https://react.dev
- Vite: https://vitejs.dev
- Tailwind: https://tailwindcss.com
- shadcn/ui: https://ui.shadcn.com
- Radix UI: https://radix-ui.com
- Motion: https://motion.dev
- Recharts: https://recharts.org
- Supabase: https://supabase.com/docs

### Community
- React Discord
- Tailwind Discord
- Supabase Discord

---

**Last Updated**: April 16, 2026
