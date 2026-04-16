# 🚀 Cy-Lend-er Quick Start Guide

Get up and running with Cy-Lend-er in 5 minutes!

## Prerequisites

- Node.js 18+ installed
- npm or pnpm package manager
- Modern web browser (Chrome, Firefox, Safari, Edge)

## Installation

### 1. Clone or Download
If you have this project, navigate to its directory:
```bash
cd cy-lend-er
```

### 2. Install Dependencies
```bash
npm install
```

This will install all required packages including:
- React, TypeScript, Tailwind CSS
- React Router, Motion, Recharts
- Supabase client
- UI component libraries

### 3. Environment Setup

The `.env` file is already configured for local development:
```env
VITE_SUPABASE_URL=http://localhost:54321
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
VITE_PORT=5173
```

> **Note**: For production, you'll need to update these with your actual Supabase credentials.

### 4. Build and Run
```bash
npm run build
```

This will:
- Compile TypeScript
- Process Tailwind CSS
- Build the React app
- Start the development server

### 5. Open in Browser
Navigate to:
```
http://localhost:5173
```

🎉 **That's it!** You should see the Cy-Lend-er landing page.

---

## First Steps

### Explore the Application

1. **Landing Page** (`/`)
   - View hero section with stats
   - Explore features grid
   - Read how-it-works section

2. **Sign Up** (Click "Get Started" or navigate to `/auth`)
   - Create account with email/phone/password
   - Complete mock Aadhaar KYC flow
   - Get verified badge

3. **Map Dashboard** (`/map`)
   - View nearby cylinders on map
   - Adjust search radius
   - Toggle demand heatmap
   - Click markers to view details

4. **Marketplace** (`/marketplace`)
   - Browse available cylinders
   - Use filters (price, distance, brand)
   - Sort by various criteria
   - View cylinder cards with trust scores

5. **List Your Cylinder** (`/list-cylinder`)
   - Fill out listing form
   - Set pricing and availability
   - Add location and photos
   - Publish listing

6. **Profile** (`/profile`)
   - View trust score ring
   - Check analytics dashboard (premium)
   - See recent activity
   - Manage KYC status

---

## Key Features to Try

### 🚨 SOS Emergency
Navigate to `/sos` or click the red SOS button
- Simulate emergency cylinder request
- See nearest lenders with ETA
- Watch countdown timer
- View live tracking

### 🎯 Booking Flow
1. Click "Book Now" on any cylinder
2. Set dates and delivery method
3. Review price breakdown
4. Mock payment process
5. See escrow protection
6. Track delivery status

### 👥 Volunteer Dashboard
Navigate to `/volunteer`
- View active deliveries
- Upload before/after photos
- Log weight measurements
- Complete deliveries

### 🛡️ Admin Panel
Navigate to `/admin`
- View platform statistics
- Review open complaints
- Check fraud flags
- Approve volunteer applications

### 💎 Premium Features
Navigate to `/premium`
- Compare plan tiers
- View pricing details
- Explore premium benefits
- Start mock free trial

---

## Mock Data

The app comes with pre-populated mock data:

### Users
- Rajesh Kumar (Trust: 92, Premium)
- Priya Sharma (Trust: 88)
- Amit Patel (Trust: 76)
- Sneha Reddy (Trust: 85, Premium)

### Cylinders
- 6 sample cylinders in Bangalore area
- Various brands (Indane, HP, Bharat Gas)
- Different weights (14.2kg, 19kg)
- Mixed availability status

### Locations
All sample data is set in Bangalore, Karnataka:
- Koramangala
- Indiranagar
- HSR Layout
- BTM Layout
- Whitefield
- Jayanagar

---

## Testing Authentication

### Sign Up Flow
1. Go to `/auth`
2. Click "Sign Up" tab
3. Enter any test data:
   - Name: Test User
   - Email: test@example.com
   - Phone: 9876543210
   - Password: Test@123
4. Click "Create Account"
5. Enter mock Aadhaar: 123456789012
6. Click "Verify Aadhaar"
7. Enter mock OTP: 123456
8. Click "Verify OTP"
9. ✅ KYC Complete!

### Login Flow
1. Go to `/auth`
2. Click "Login" tab
3. Enter any email/phone
4. Enter any password
5. Click "Login"
6. Redirected to Map Dashboard

> **Note**: Authentication is mocked for demo purposes. In production, implement proper Supabase auth.

---

## Theme Toggle

Click the sun/moon icon in the navbar to switch between:
- ☀️ Light mode (clean whites, crisp shadows)
- 🌙 Dark mode (deep navy, glowing teal accents)

The theme preference is saved automatically.

---

## Responsive Design

Test the app on different screen sizes:

### Desktop (> 1024px)
- Full navigation bar
- Multi-column layouts
- Expanded sidebars
- Detailed analytics charts

### Tablet (768px - 1024px)
- Condensed navigation
- 2-column grids
- Collapsible sidebars

### Mobile (< 768px)
- Hamburger menu
- Single column layouts
- Touch-optimized buttons
- Swipeable cards

---

## Common Issues

### Port Already in Use
If port 5173 is occupied:
1. Edit `.env`
2. Change `VITE_PORT=5173` to another port
3. Rebuild: `npm run build`

### Dark Mode Not Working
1. Check browser support for CSS custom properties
2. Clear browser cache
3. Try toggling theme multiple times

### Map Not Loading
The map uses a mock interface. For real Google Maps:
1. Get API key from Google Cloud Console
2. Add to `.env`: `VITE_GOOGLE_MAPS_API_KEY=your_key`
3. Update MapDashboard.tsx to use real Google Maps

### Styles Not Applying
1. Ensure Tailwind CSS is running
2. Check `/src/styles/` files are imported
3. Clear build cache: `rm -rf dist node_modules/.vite`
4. Rebuild: `npm install && npm run build`

---

## Project Structure Quick Reference

```
src/
├── app/
│   ├── components/          # Reusable components
│   │   ├── ui/             # shadcn/ui base components
│   │   ├── CylinderCard.tsx
│   │   ├── GlassCard.tsx
│   │   ├── Navbar.tsx
│   │   └── ...
│   ├── pages/              # Page components
│   │   ├── Landing.tsx
│   │   ├── Auth.tsx
│   │   ├── MapDashboard.tsx
│   │   └── ...
│   ├── App.tsx
│   ├── routes.tsx
│   └── Root.tsx
├── lib/
│   └── supabase.ts         # Supabase client
└── styles/
    ├── fonts.css           # Syne + DM Sans
    ├── theme.css           # Design tokens
    └── index.css

supabase/functions/server/
├── index.tsx               # Hono API server
└── kv_store.tsx           # Data persistence
```

---

## Development Workflow

### Making Changes

1. **Edit Components**: Modify files in `/src/app/components/`
2. **Add Pages**: Create new pages in `/src/app/pages/`
3. **Update Routes**: Add routes in `/src/app/routes.tsx`
4. **Customize Styles**: Edit `/src/styles/theme.css`
5. **API Changes**: Modify `/supabase/functions/server/index.tsx`

### Hot Reload
Changes are reflected automatically. If not:
- Save file
- Check terminal for errors
- Refresh browser

---

## Next Steps

### For Development
1. ✅ Explore all 12+ screens
2. ✅ Test light/dark themes
3. ✅ Try mobile responsive views
4. ✅ Review component library
5. ✅ Check API endpoints

### For Production
1. 🔧 Set up real Supabase project
2. 🔧 Implement real authentication
3. 🔧 Integrate payment gateway (Razorpay)
4. 🔧 Add Google Maps API
5. 🔧 Implement real KYC verification (UIDAI)
6. 🔧 Add proper error handling
7. 🔧 Set up monitoring & logging
8. 🔧 Deploy to production

---

## Resources

- **Full Documentation**: See `/README.md`
- **API Reference**: See `/API_DOCUMENTATION.md`
- **Database Schema**: See `/SCHEMA.sql`

## Support

Having issues? Check:
1. Terminal for error messages
2. Browser console for JavaScript errors
3. Network tab for API failures

---

## Keyboard Shortcuts

- `Ctrl/Cmd + K` - Focus search
- `Ctrl/Cmd + /` - Toggle theme
- `Esc` - Close modals/menus

---

**Happy Building! 🛢️**

Made with ❤️ for India's LPG sharing community
