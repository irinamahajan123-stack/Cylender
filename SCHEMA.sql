-- =====================================================
-- CY-LEND-ER DATABASE SCHEMA
-- =====================================================
-- NOTE: This schema is for reference only. 
-- In Figma Make environment, use the kv_store table via kv_store.tsx
-- =====================================================

-- Users Table
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(15) UNIQUE,
  name VARCHAR(255) NOT NULL,
  aadhaar_number VARCHAR(12) UNIQUE, -- Encrypted in production
  aadhaar_verified BOOLEAN DEFAULT false,
  kyc_status VARCHAR(20) DEFAULT 'pending', -- pending, verified, rejected
  trust_score INTEGER DEFAULT 50, -- 0-100
  premium_tier VARCHAR(20) DEFAULT 'free', -- free, basic, premium
  premium_expires_at TIMESTAMP,
  profile_photo_url TEXT,
  address JSONB, -- {line1, line2, city, state, pincode, lat, lng}
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true,
  total_deliveries INTEGER DEFAULT 0,
  total_bookings INTEGER DEFAULT 0
);

-- Cylinders Table
CREATE TABLE cylinders (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id UUID REFERENCES users(id) ON DELETE CASCADE,
  weight_kg DECIMAL(5,2) NOT NULL, -- 14.2, 19, etc.
  cylinder_type VARCHAR(50) NOT NULL, -- domestic, commercial
  brand VARCHAR(100),
  price_per_day DECIMAL(10,2) NOT NULL,
  deposit_amount DECIMAL(10,2) DEFAULT 0,
  is_available BOOLEAN DEFAULT true,
  location JSONB NOT NULL, -- {lat, lng, address}
  photos JSONB, -- array of photo URLs
  description TEXT,
  condition VARCHAR(20) DEFAULT 'good', -- excellent, good, fair
  last_refill_date DATE,
  gas_level_percent INTEGER DEFAULT 100,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  total_bookings INTEGER DEFAULT 0,
  avg_rating DECIMAL(3,2) DEFAULT 5.0
);

-- Bookings Table
CREATE TABLE bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  cylinder_id UUID REFERENCES cylinders(id) ON DELETE CASCADE,
  borrower_id UUID REFERENCES users(id) ON DELETE CASCADE,
  lender_id UUID REFERENCES users(id),
  status VARCHAR(20) DEFAULT 'pending', -- pending, accepted, in_progress, delivered, completed, cancelled
  booking_type VARCHAR(20) DEFAULT 'rental', -- rental, emergency
  start_date TIMESTAMP NOT NULL,
  end_date TIMESTAMP,
  expected_return_date TIMESTAMP,
  actual_return_date TIMESTAMP,
  rental_amount DECIMAL(10,2) NOT NULL,
  escrow_amount DECIMAL(10,2) NOT NULL,
  escrow_status VARCHAR(20) DEFAULT 'held', -- held, released, refunded
  delivery_method VARCHAR(20), -- self_pickup, volunteer_delivery
  volunteer_id UUID REFERENCES users(id),
  delivery_photos JSONB, -- before/after photos
  weight_log JSONB, -- {before: 14.2, after: 13.8}
  pickup_location JSONB,
  dropoff_location JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  completed_at TIMESTAMP
);

-- Payments Table
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID REFERENCES bookings(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id),
  amount DECIMAL(10,2) NOT NULL,
  payment_type VARCHAR(20) NOT NULL, -- escrow, rental, deposit, premium_subscription
  payment_method VARCHAR(50), -- upi, card, wallet
  payment_status VARCHAR(20) DEFAULT 'pending', -- pending, completed, failed, refunded
  transaction_id VARCHAR(255) UNIQUE,
  razorpay_order_id VARCHAR(255),
  razorpay_payment_id VARCHAR(255),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Trust Scores & Reviews Table
CREATE TABLE reviews (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID REFERENCES bookings(id) ON DELETE CASCADE,
  reviewer_id UUID REFERENCES users(id),
  reviewee_id UUID REFERENCES users(id),
  rating INTEGER CHECK (rating >= 1 AND rating <= 5),
  review_text TEXT,
  review_type VARCHAR(20), -- lender_review, borrower_review, volunteer_review
  created_at TIMESTAMP DEFAULT NOW()
);

-- Complaints Table
CREATE TABLE complaints (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  complainant_id UUID REFERENCES users(id),
  booking_id UUID REFERENCES bookings(id),
  accused_id UUID REFERENCES users(id),
  complaint_type VARCHAR(50), -- fraud, damaged_cylinder, non_return, payment_issue
  description TEXT NOT NULL,
  status VARCHAR(20) DEFAULT 'open', -- open, under_review, resolved, closed
  priority VARCHAR(20) DEFAULT 'medium', -- low, medium, high, critical
  admin_notes TEXT,
  resolution TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  resolved_at TIMESTAMP
);

-- Fraud Flags Table
CREATE TABLE fraud_flags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  flagged_by VARCHAR(20), -- system, admin, user_report
  flag_type VARCHAR(50), -- fake_kyc, multiple_accounts, non_payment, damaged_goods
  severity VARCHAR(20) DEFAULT 'medium', -- low, medium, high, critical
  description TEXT,
  evidence JSONB, -- array of evidence URLs/data
  status VARCHAR(20) DEFAULT 'active', -- active, resolved, false_positive
  created_at TIMESTAMP DEFAULT NOW(),
  resolved_at TIMESTAMP
);

-- Volunteer Applications Table
CREATE TABLE volunteer_applications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  status VARCHAR(20) DEFAULT 'pending', -- pending, approved, rejected
  vehicle_type VARCHAR(50), -- bike, scooter, car
  vehicle_number VARCHAR(20),
  driving_license VARCHAR(50),
  background_check_status VARCHAR(20) DEFAULT 'pending',
  admin_notes TEXT,
  applied_at TIMESTAMP DEFAULT NOW(),
  reviewed_at TIMESTAMP,
  reviewed_by UUID REFERENCES users(id)
);

-- Volunteer Deliveries Table
CREATE TABLE volunteer_deliveries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID REFERENCES bookings(id) ON DELETE CASCADE,
  volunteer_id UUID REFERENCES users(id),
  status VARCHAR(20) DEFAULT 'assigned', -- assigned, picked_up, in_transit, delivered, completed
  pickup_time TIMESTAMP,
  delivery_time TIMESTAMP,
  delivery_fee DECIMAL(10,2),
  distance_km DECIMAL(5,2),
  before_photos JSONB,
  after_photos JSONB,
  weight_before DECIMAL(5,2),
  weight_after DECIMAL(5,2),
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- SOS Emergency Requests Table
CREATE TABLE sos_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  requester_id UUID REFERENCES users(id),
  location JSONB NOT NULL, -- {lat, lng, address}
  urgency VARCHAR(20) DEFAULT 'high', -- medium, high, critical
  status VARCHAR(20) DEFAULT 'active', -- active, matched, completed, expired
  nearest_lenders JSONB, -- array of nearby lender IDs and distances
  matched_booking_id UUID REFERENCES bookings(id),
  expires_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW(),
  resolved_at TIMESTAMP
);

-- Premium Subscriptions Table
CREATE TABLE premium_subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  tier VARCHAR(20) NOT NULL, -- basic, premium
  price DECIMAL(10,2) NOT NULL,
  billing_cycle VARCHAR(20), -- monthly, yearly
  start_date TIMESTAMP DEFAULT NOW(),
  end_date TIMESTAMP NOT NULL,
  auto_renew BOOLEAN DEFAULT true,
  payment_id UUID REFERENCES payments(id),
  status VARCHAR(20) DEFAULT 'active', -- active, expired, cancelled
  created_at TIMESTAMP DEFAULT NOW()
);

-- Analytics Events Table (for premium users)
CREATE TABLE analytics_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  event_type VARCHAR(50), -- listing_view, booking_request, search, filter_applied
  event_data JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Notifications Table
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  message TEXT NOT NULL,
  notification_type VARCHAR(50), -- booking, payment, kyc, alert, promotion
  is_read BOOLEAN DEFAULT false,
  action_url TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Support Tickets Table
CREATE TABLE support_tickets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  ticket_number VARCHAR(20) UNIQUE NOT NULL,
  subject VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  category VARCHAR(50), -- technical, billing, kyc, general
  priority VARCHAR(20) DEFAULT 'medium',
  status VARCHAR(20) DEFAULT 'open', -- open, in_progress, waiting_user, resolved, closed
  assigned_to UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  resolved_at TIMESTAMP
);

-- Support Ticket Messages Table
CREATE TABLE support_messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  ticket_id UUID REFERENCES support_tickets(id) ON DELETE CASCADE,
  sender_id UUID REFERENCES users(id),
  sender_type VARCHAR(20), -- user, admin
  message TEXT NOT NULL,
  attachments JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Revenue Stats Table (for admin dashboard)
CREATE TABLE revenue_stats (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  date DATE NOT NULL,
  total_bookings INTEGER DEFAULT 0,
  total_revenue DECIMAL(12,2) DEFAULT 0,
  platform_fee DECIMAL(12,2) DEFAULT 0,
  premium_subscriptions INTEGER DEFAULT 0,
  active_users INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Indexes for Performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_trust_score ON users(trust_score);
CREATE INDEX idx_cylinders_owner ON cylinders(owner_id);
CREATE INDEX idx_cylinders_available ON cylinders(is_available);
CREATE INDEX idx_bookings_borrower ON bookings(borrower_id);
CREATE INDEX idx_bookings_lender ON bookings(lender_id);
CREATE INDEX idx_bookings_status ON bookings(status);
CREATE INDEX idx_payments_user ON payments(user_id);
CREATE INDEX idx_payments_booking ON payments(booking_id);
CREATE INDEX idx_complaints_status ON complaints(status);
CREATE INDEX idx_fraud_flags_user ON fraud_flags(user_id);
CREATE INDEX idx_sos_status ON sos_requests(status);

-- =====================================================
-- SAMPLE QUERIES FOR KV_STORE IMPLEMENTATION
-- =====================================================
-- Since we use kv_store in Figma Make, here's how to map:
-- 
-- Store user: kv.set(`user:${userId}`, userData)
-- Get user: kv.get(`user:${userId}`)
-- List cylinders by owner: kv.getByPrefix(`cylinder:owner:${ownerId}:`)
-- Store booking: kv.set(`booking:${bookingId}`, bookingData)
-- Get all active bookings: kv.getByPrefix(`booking:status:active:`)
-- =====================================================
