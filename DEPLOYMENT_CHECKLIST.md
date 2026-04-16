# 🚀 Cy-Lend-er Deployment Checklist

Complete checklist for deploying Cy-Lend-er to production.

---

## Pre-Deployment Checklist

### ✅ Code Quality

- [ ] All TypeScript errors resolved
- [ ] No console errors in browser
- [ ] All pages load correctly
- [ ] Mobile responsive tested
- [ ] Dark/light themes working
- [ ] All navigation links functional
- [ ] Forms submit successfully
- [ ] Error handling in place

### ✅ Environment Setup

- [ ] Production Supabase project created
- [ ] Environment variables configured
- [ ] API keys secured (not in code)
- [ ] Database schema applied
- [ ] Storage buckets created
- [ ] Edge functions deployed
- [ ] CORS configured correctly

### ✅ Security Review

- [ ] No API keys in client code
- [ ] No sensitive data in localStorage
- [ ] HTTPS enforced
- [ ] Content Security Policy set
- [ ] Input validation on all forms
- [ ] SQL injection prevention
- [ ] XSS protection enabled
- [ ] CSRF tokens implemented
- [ ] Rate limiting configured
- [ ] Password requirements enforced

### ✅ Performance Optimization

- [ ] Images optimized (WebP format)
- [ ] Fonts preloaded
- [ ] Code splitting enabled
- [ ] Lazy loading implemented
- [ ] Bundle size analyzed
- [ ] Lighthouse score > 90
- [ ] First Contentful Paint < 1.5s
- [ ] Time to Interactive < 3.5s
- [ ] Cache headers configured

### ✅ SEO & Meta Tags

- [ ] Title tags optimized
- [ ] Meta descriptions added
- [ ] Open Graph tags set
- [ ] Twitter Card tags added
- [ ] Sitemap generated
- [ ] Robots.txt configured
- [ ] Canonical URLs set
- [ ] Schema markup added

### ✅ Analytics & Monitoring

- [ ] Google Analytics integrated
- [ ] Error tracking setup (Sentry)
- [ ] Performance monitoring enabled
- [ ] User behavior tracking
- [ ] Conversion tracking configured
- [ ] API monitoring setup
- [ ] Uptime monitoring active

---

## Environment Variables

### Required for Production

Create `.env.production`:

```env
# Supabase
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGc...your-key
VITE_SUPABASE_SERVICE_ROLE_KEY=eyJhbG...service-key (server only)

# Google Maps
VITE_GOOGLE_MAPS_API_KEY=AIza...your-maps-key

# Payment Gateway (Razorpay)
VITE_RAZORPAY_KEY_ID=rzp_live_...
RAZORPAY_KEY_SECRET=secret_key (server only)

# Analytics
VITE_GA_TRACKING_ID=G-...
VITE_SENTRY_DSN=https://...@sentry.io/...

# API URLs
VITE_API_BASE_URL=https://your-project.supabase.co/functions/v1
VITE_APP_URL=https://cy-lender.in

# Feature Flags
VITE_ENABLE_PAYMENTS=true
VITE_ENABLE_KYC=true
VITE_MAINTENANCE_MODE=false
```

### Environment-Specific Settings

**Development:**
- Debug mode enabled
- Detailed error messages
- Hot reload active

**Staging:**
- Production-like environment
- Test payment gateway
- Limited access

**Production:**
- Error tracking only
- Optimized builds
- Full caching

---

## Database Setup

### 1. Create Supabase Project

```bash
# Visit https://app.supabase.com
# Create new project
# Note: Project URL and API keys
```

### 2. Run SQL Schema

Execute `/SCHEMA.sql` in Supabase SQL Editor:

```sql
-- Create all tables
-- Set up indexes
-- Configure Row Level Security (RLS)
-- Create database functions
```

### 3. Set Up Storage Buckets

```sql
-- Create buckets for:
-- - user-avatars (public)
-- - cylinder-photos (public)
-- - kyc-documents (private)
-- - delivery-photos (private)
```

### 4. Configure RLS Policies

```sql
-- Enable RLS on all tables
-- Create policies for user access
-- Restrict admin operations
```

---

## Supabase Edge Functions

### Deploy Server Function

```bash
# Install Supabase CLI
npm install -g supabase

# Login
supabase login

# Link project
supabase link --project-ref your-project-ref

# Deploy edge function
supabase functions deploy make-server-9b6d3cb2

# Set secrets
supabase secrets set RAZORPAY_KEY_SECRET=your-secret
```

### Test Edge Function

```bash
curl https://your-project.supabase.co/functions/v1/make-server-9b6d3cb2/health
```

Expected response:
```json
{"status":"ok","service":"Cy-Lend-er API"}
```

---

## Payment Gateway Integration

### Razorpay Setup

1. **Create Account**: https://razorpay.com
2. **Get API Keys**: Dashboard → Settings → API Keys
3. **Configure Webhooks**:
   - URL: `https://your-api.com/webhooks/razorpay`
   - Events: `payment.captured`, `payment.failed`
4. **Test Mode**: Use test keys first
5. **Go Live**: Switch to live keys after testing

### Payment Flow

```typescript
// Client-side
import Razorpay from '@razorpay/razorpay-checkout';

const options = {
  key: import.meta.env.VITE_RAZORPAY_KEY_ID,
  amount: 95000, // 950 INR in paise
  currency: 'INR',
  name: 'Cy-Lend-er',
  description: 'Cylinder Booking',
  handler: function(response) {
    // Verify payment on server
    verifyPayment(response.razorpay_payment_id);
  }
};

const rzp = new Razorpay(options);
rzp.open();
```

---

## KYC Integration

### Aadhaar Verification (UIDAI)

⚠️ **Production Requirements:**
- Register as UIDAI Authentication User Agency (AUA)
- Get authentication license
- Use certified APIs only
- Comply with Aadhaar Act regulations

### Mock to Real Migration

Replace mock KYC in `/src/app/pages/Auth.tsx`:

```typescript
// Production Aadhaar verification
async function verifyAadhaar(aadhaarNumber: string) {
  const response = await fetch('/api/kyc/verify', {
    method: 'POST',
    body: JSON.stringify({ aadhaarNumber }),
    headers: { 'Content-Type': 'application/json' }
  });
  
  const { sessionId } = await response.json();
  return sessionId; // Use for OTP verification
}
```

---

## Google Maps Integration

### Get API Key

1. Visit: https://console.cloud.google.com
2. Enable Maps JavaScript API
3. Enable Places API
4. Enable Geocoding API
5. Create credentials
6. Restrict key to your domain

### Replace Mock Map

In `/src/app/pages/MapDashboard.tsx`:

```typescript
import { GoogleMap, Marker, useLoadScript } from '@react-google-maps/api';

const { isLoaded } = useLoadScript({
  googleMapsApiKey: import.meta.env.VITE_GOOGLE_MAPS_API_KEY
});

if (!isLoaded) return <div>Loading...</div>;

return (
  <GoogleMap
    zoom={12}
    center={{ lat: 12.9716, lng: 77.5946 }}
  >
    {cylinders.map(c => (
      <Marker key={c.id} position={c.location} />
    ))}
  </GoogleMap>
);
```

---

## Build & Deployment

### 1. Build for Production

```bash
# Clean previous builds
rm -rf dist

# Build
npm run build

# Output in /dist directory
```

### 2. Test Production Build Locally

```bash
npm run preview
```

### 3. Deploy Options

#### Option A: Vercel (Recommended)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel

# Production deployment
vercel --prod
```

#### Option B: Netlify

```bash
# Install Netlify CLI
npm i -g netlify-cli

# Deploy
netlify deploy

# Production
netlify deploy --prod
```

#### Option C: Static Hosting

Upload `/dist` folder to:
- AWS S3 + CloudFront
- Google Cloud Storage
- Azure Static Web Apps
- GitHub Pages

---

## DNS & Domain Setup

### 1. Configure Domain

```
# A Record
@ → Your server IP

# CNAME Record
www → your-app.vercel.app

# TXT Record (for verification)
@ → verification-code
```

### 2. SSL Certificate

- Use Let's Encrypt (free)
- Or platform-provided SSL
- Force HTTPS redirect

### 3. Update Environment

```env
VITE_APP_URL=https://cy-lender.in
```

---

## Post-Deployment Testing

### ✅ Functional Tests

- [ ] Sign up flow works
- [ ] Login flow works
- [ ] KYC verification (if real)
- [ ] List cylinder
- [ ] Book cylinder
- [ ] Payment process (test mode)
- [ ] SOS request
- [ ] Support ticket
- [ ] Profile updates
- [ ] Admin panel access

### ✅ Performance Tests

```bash
# Lighthouse
lighthouse https://cy-lender.in --view

# Load time
curl -w "@curl-format.txt" -o /dev/null -s https://cy-lender.in
```

### ✅ Security Tests

- [ ] HTTPS everywhere
- [ ] Security headers present
- [ ] No sensitive data exposed
- [ ] CORS properly configured
- [ ] API rate limiting works
- [ ] Input validation working

---

## Monitoring Setup

### Error Tracking (Sentry)

```bash
npm install @sentry/react

# In App.tsx
import * as Sentry from "@sentry/react";

Sentry.init({
  dsn: import.meta.env.VITE_SENTRY_DSN,
  environment: "production",
  tracesSampleRate: 1.0,
});
```

### Analytics (Google Analytics)

```typescript
import ReactGA from 'react-ga4';

ReactGA.initialize(import.meta.env.VITE_GA_TRACKING_ID);

// Track page views
ReactGA.send({ hitType: "pageview", page: location.pathname });
```

### Uptime Monitoring

Use services like:
- UptimeRobot (free tier available)
- Pingdom
- StatusCake

---

## Launch Checklist

### Day Before Launch

- [ ] All tests passing
- [ ] Production environment ready
- [ ] Backup strategy in place
- [ ] Rollback plan documented
- [ ] Team briefed
- [ ] Support channels ready

### Launch Day

- [ ] Deploy to production
- [ ] Smoke test all features
- [ ] Monitor error rates
- [ ] Check analytics setup
- [ ] Announce launch
- [ ] Monitor user feedback

### Day After Launch

- [ ] Review error logs
- [ ] Check performance metrics
- [ ] Analyze user behavior
- [ ] Address critical issues
- [ ] Plan next iteration

---

## Rollback Plan

### If Issues Detected

1. **Immediate**: Revert to previous deployment
   ```bash
   vercel rollback
   ```

2. **Database**: Restore from backup
   ```sql
   -- Restore from point-in-time
   ```

3. **Communication**: Notify users of downtime

4. **Post-Mortem**: Document what went wrong

---

## Legal & Compliance

### Required Pages

- [ ] Terms of Service
- [ ] Privacy Policy
- [ ] Refund Policy
- [ ] Cookie Policy
- [ ] Contact Information

### Data Protection

- [ ] GDPR compliance (if EU users)
- [ ] Data retention policy
- [ ] User data export feature
- [ ] Account deletion feature
- [ ] Consent management

### India-Specific

- [ ] Aadhaar Act compliance
- [ ] IT Act 2000 compliance
- [ ] Payment regulations (RBI)
- [ ] GST registration (if required)

---

## Maintenance Mode

Create `/public/maintenance.html`:

```html
<!DOCTYPE html>
<html>
<head>
  <title>Maintenance - Cy-Lend-er</title>
</head>
<body>
  <h1>Under Maintenance</h1>
  <p>We'll be back soon!</p>
</body>
</html>
```

Toggle via environment variable:
```env
VITE_MAINTENANCE_MODE=true
```

---

## Support & Documentation

### User Support

- [ ] Help center created
- [ ] FAQ documented
- [ ] Video tutorials recorded
- [ ] Support email setup
- [ ] Chatbot configured

### Developer Documentation

- [ ] API docs published
- [ ] Changelog maintained
- [ ] Architecture documented
- [ ] Runbooks created

---

## Scaling Considerations

### When to Scale

- [ ] > 1000 daily active users
- [ ] > 10,000 database rows
- [ ] > 500ms average response time
- [ ] > 80% server capacity

### Scaling Strategy

1. **Database**: Move to dedicated instance
2. **CDN**: Use for static assets
3. **Caching**: Redis for API responses
4. **Load Balancing**: Multiple server instances
5. **Auto-scaling**: Cloud platform features

---

**Ready to Deploy? Good Luck! 🚀**
