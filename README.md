# 🛢️ Cy-Lend-er

**India's First LPG Cylinder Peer-to-Peer Sharing Marketplace**

A comprehensive web application for sharing LPG cylinders between verified users in India. Built with React, TypeScript, Tailwind CSS, and Supabase.

---

## 🎨 Design System

### Color Palette
- **Deep Navy**: `#0A0F1E` - Primary background (dark mode)
- **Electric Teal**: `#00D4B8` - Primary brand color, CTAs, highlights
- **Warm Amber**: `#FF8C00` - Premium features, accents
- **Neutrals**: Clean whites and soft grays for balance

### Typography
- **Headings**: Syne (Bold, Geometric)
- **Body**: DM Sans (Clean, Modern)

### Design Principles
- Glassmorphism cards with backdrop blur
- Subtle grain textures on backgrounds
- Glowing teal accents in dark mode
- Crisp shadows in light mode
- Rounded corners (12-16px)
- 8pt spacing grid
- Smooth transitions between states

---

## 🚀 Features

### Core Features
1. **Landing/Home Page** - Hero section, feature grid, how-it-works
2. **Authentication** - Login/Signup with Aadhaar KYC flow
3. **Live Map Dashboard** - Full-screen view with nearby cylinders, heatmap overlay
4. **Marketplace** - Filter sidebar, cylinder cards with trust scores
5. **Cylinder Listing** - Creation form with pricing and availability
6. **Booking & Escrow** - Payment hold UI, delivery tracking
7. **Profile** - Trust score ring, usage analytics (premium)
8. **SOS Emergency** - Red alert UI, nearest lender map
9. **Volunteer Dashboard** - Active deliveries, photo upload
10. **Admin Panel** - Complaints table, fraud flags, revenue stats
11. **Support** - Ticket creation and status tracker
12. **Premium Upgrade** - Feature comparison table

### Key Differentiators
- ✅ Aadhaar KYC verification for trust
- 🔒 Escrow-based payment protection
- 📍 Real-time location-based matching
- 🚨 Emergency SOS request system
- 🤝 Community volunteer delivery network
- 📊 Premium analytics dashboard
- ⭐ Trust score system

---

## 📁 Project Structure

```
cy-lend-er/
├── src/
│   ├── app/
│   │   ├── components/       # Reusable components
│   │   │   ├── ui/          # shadcn/ui components
│   │   │   ├── CylinderCard.tsx
│   │   │   ├── GlassCard.tsx
│   │   │   ├── Navbar.tsx
│   │   │   ├── StatusBadge.tsx
│   │   │   ├── ThemeToggle.tsx
│   │   │   └── TrustScoreRing.tsx
│   │   ├── pages/           # All page components
│   │   │   ├── Landing.tsx
│   │   │   ├── Auth.tsx
│   │   │   ├── MapDashboard.tsx
│   │   │   ├── Marketplace.tsx
│   │   │   ├── ListCylinder.tsx
│   │   │   ├── Booking.tsx
│   │   │   ├── Profile.tsx
│   │   │   ├── SOS.tsx
│   │   │   ├── Volunteer.tsx
│   │   │   ├── Admin.tsx
│   │   │   ├── Support.tsx
│   │   │   └── Premium.tsx
│   │   ├── App.tsx
│   │   ├── routes.tsx
│   │   └── Root.tsx
│   ├── lib/
│   │   └── supabase.ts      # Supabase client
│   └── styles/
│       ├── fonts.css
│       ├── theme.css        # Design tokens
│       └── index.css
├── supabase/
│   └── functions/
│       └── server/
│           ├── index.tsx    # Hono web server
│           └── kv_store.tsx # KV store utilities
├── .env                     # Environment variables
├── .env.example            # Example env file
├── SCHEMA.sql              # Database schema (reference)
└── README.md

```

---

## 🛠️ Tech Stack

### Frontend
- **React 18.3** - UI framework
- **TypeScript** - Type safety
- **Tailwind CSS v4** - Styling
- **React Router 7** - Navigation (Data mode)
- **Motion/React** - Animations
- **Recharts** - Analytics charts
- **Lucide React** - Icons
- **shadcn/ui** - Component library
- **next-themes** - Theme management
- **Sonner** - Toast notifications

### Backend
- **Supabase** - Backend as a Service
- **Hono** - Edge function web server
- **Deno** - Runtime environment
- **KV Store** - Data persistence

---

## 📦 Installation & Setup

### Prerequisites
- Node.js 18+
- npm or pnpm
- Supabase account (optional for production)

### 1. Install Dependencies
```bash
npm install
```

### 2. Environment Setup
Copy the example env file:
```bash
cp .env.example .env
```

Edit `.env` with your configuration:
```env
VITE_SUPABASE_URL=http://localhost:54321
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
VITE_PORT=5173
VITE_GOOGLE_MAPS_API_KEY=your_google_maps_key
```

### 3. Run Development Server
```bash
npm run build
```

The app will be available at `http://localhost:5173`

---

## 🗄️ Database Schema

See `SCHEMA.sql` for the complete database schema including:

- **users** - User profiles, KYC status, trust scores
- **cylinders** - Cylinder listings with availability
- **bookings** - Rental transactions with escrow
- **payments** - Payment records
- **reviews** - User ratings and feedback
- **complaints** - Support tickets and disputes
- **fraud_flags** - Security and fraud detection
- **volunteer_applications** - Delivery volunteer queue
- **sos_requests** - Emergency cylinder requests
- **premium_subscriptions** - Premium tier management

### KV Store Implementation

In Figma Make environment, data is stored using the KV store:

```typescript
// Store data
await kv.set(`user:${userId}`, userData);

// Retrieve data
const user = await kv.get(`user:${userId}`);

// Query by prefix
const userBookings = await kv.getByPrefix(`booking:user:${userId}:`);
```

---

## 🔐 Authentication Flow

1. **Sign Up**
   - Enter basic details (name, email, phone, password)
   - Account created with default trust score

2. **Aadhaar KYC**
   - Enter 12-digit Aadhaar number
   - OTP verification sent to registered mobile
   - Enter 6-digit OTP
   - KYC verified badge awarded

3. **Login**
   - Email/phone + password
   - Session management via Supabase Auth

**⚠️ Important**: Figma Make is not intended for production use with real PII data. For production:
- Implement proper encryption for Aadhaar numbers
- Comply with Indian data protection laws
- Use certified Aadhaar verification APIs (UIDAI)
- Implement proper security measures

---

## 🔌 API Endpoints

Base URL: `${SUPABASE_URL}/functions/v1/make-server-9b6d3cb2`

### Users
- `GET /users/:userId` - Get user profile
- `PUT /users/:userId` - Update user profile

### Cylinders
- `GET /cylinders` - List all cylinders (with filters)
- `GET /cylinders/:cylinderId` - Get cylinder details
- `POST /cylinders` - Create listing
- `PUT /cylinders/:cylinderId` - Update listing

### Bookings
- `POST /bookings` - Create booking
- `GET /bookings/:bookingId` - Get booking details
- `PUT /bookings/:bookingId/status` - Update status

### SOS
- `POST /sos` - Create emergency request

### Support
- `POST /support/tickets` - Create support ticket

### Admin
- `GET /admin/complaints` - List complaints

### Analytics (Premium)
- `GET /analytics/:userId` - Get user analytics

### Volunteer
- `GET /volunteer/:volunteerId/deliveries` - Get deliveries
- `PUT /deliveries/:deliveryId` - Update delivery

---

## 🎨 Component Library

### Core Components

**TrustScoreRing**
```tsx
<TrustScoreRing score={92} size="lg" showLabel />
```

**StatusBadge**
```tsx
<StatusBadge status="verified" />
<StatusBadge status="premium" />
```

**CylinderCard**
```tsx
<CylinderCard 
  cylinder={cylinderData}
  onBook={handleBook}
  onViewDetails={handleView}
/>
```

**GlassCard**
```tsx
<GlassCard hover className="p-6">
  Content here
</GlassCard>
```

---

## 🌗 Theme System

Dual light/dark theme with automatic system detection:

```tsx
import { useTheme } from 'next-themes';

const { theme, setTheme } = useTheme();
setTheme('dark'); // or 'light'
```

Theme colors automatically adapt:
- Light mode: Clean whites, crisp shadows
- Dark mode: Deep navy, glowing teal accents

---

## 📱 Responsive Design

Breakpoints:
- Mobile: `< 768px`
- Tablet: `768px - 1024px`
- Desktop: `> 1024px`

All screens are fully responsive with mobile-first approach.

---

## 🚀 Deployment

### Build for Production
```bash
npm run build
```

Output in `dist/` directory.

### Environment Variables for Production
Ensure these are set:
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
- `VITE_GOOGLE_MAPS_API_KEY` (optional)

---

## 🔒 Security Notes

1. **Aadhaar Data**: Never store raw Aadhaar numbers. Use verification tokens only.
2. **Escrow**: Implement proper payment gateway integration (Razorpay, etc.)
3. **API Keys**: Never commit API keys to version control
4. **HTTPS**: Always use HTTPS in production
5. **Rate Limiting**: Implement rate limiting on API endpoints
6. **Input Validation**: Sanitize all user inputs

---

## 📊 Premium Features

### Free Tier
- List up to 2 cylinders
- Basic search & filters
- Standard support

### Basic (₹199/month)
- List up to 5 cylinders
- Priority search results
- Advanced analytics

### Premium (₹499/month)
- Unlimited listings
- Featured listings
- Real-time analytics dashboard
- Priority support
- API access
- Demand heatmap

---

## 🤝 Contributing

This is a prototype application. For production use:
1. Implement proper authentication & authorization
2. Add comprehensive error handling
3. Implement payment gateway integration
4. Add real Google Maps integration
5. Implement real-time notifications
6. Add comprehensive testing
7. Implement proper logging & monitoring

---

## 📄 License

This project is for demonstration purposes only.

---

## 👨‍💻 Developer Notes

### Key Files to Customize
- `/src/styles/theme.css` - Design tokens
- `/src/app/components/Navbar.tsx` - Navigation
- `/supabase/functions/server/index.tsx` - API routes
- `/.env` - Environment configuration

### Adding New Pages
1. Create page in `/src/app/pages/`
2. Add route in `/src/app/routes.tsx`
3. Add navigation link in `Navbar.tsx`

### Styling Guidelines
- Use Tailwind utility classes
- Follow 8pt spacing grid
- Use design tokens from theme.css
- Maintain glassmorphism aesthetic

---

## 🐛 Known Issues & Limitations

1. **Google Maps**: Using mock map interface (API key required for real maps)
2. **Aadhaar Verification**: Simulated flow (requires UIDAI integration)
3. **Payment Gateway**: Mock implementation (requires Razorpay/Stripe integration)
4. **File Upload**: UI only (requires storage bucket setup)
5. **Real-time Updates**: Polling needed (WebSocket implementation recommended)

---

## 📞 Support

For questions or issues, create a support ticket via the Support page in the app.

---

**Built with ❤️ for India's LPG sharing community**
