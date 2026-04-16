# Cy-Lend-er API Documentation

## Base URL
```
https://{your-project-id}.supabase.co/functions/v1/make-server-9b6d3cb2
```

For local development:
```
http://localhost:54321/functions/v1/make-server-9b6d3cb2
```

## Authentication
All requests should include:
```
Authorization: Bearer {SUPABASE_ANON_KEY}
Content-Type: application/json
```

---

## Endpoints

### Health Check

**GET** `/health`

Check if the server is running.

**Response:**
```json
{
  "status": "ok",
  "service": "Cy-Lend-er API"
}
```

---

## User Management

### Get User Profile

**GET** `/users/:userId`

Retrieve user profile information.

**Parameters:**
- `userId` (string, required) - User ID

**Response:**
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "name": "John Doe",
  "phone": "+919876543210",
  "trustScore": 85,
  "kycVerified": true,
  "premiumTier": "free",
  "totalListings": 2,
  "totalBookings": 10,
  "createdAt": "2024-01-15T10:30:00Z"
}
```

### Update User Profile

**PUT** `/users/:userId`

Update user information.

**Request Body:**
```json
{
  "name": "John Doe",
  "phone": "+919876543210",
  "address": {
    "line1": "123 Main St",
    "city": "Bangalore",
    "state": "Karnataka",
    "pincode": "560001"
  }
}
```

---

## Cylinder Management

### List All Cylinders

**GET** `/cylinders`

Get list of cylinders with optional filters.

**Query Parameters:**
- `available` (boolean, optional) - Filter by availability
- `brand` (string, optional) - Filter by brand name
- `maxDistance` (number, optional) - Maximum distance in km

**Response:**
```json
[
  {
    "id": "uuid",
    "ownerId": "uuid",
    "weight": 14.2,
    "brand": "Indane",
    "pricePerDay": 150,
    "isAvailable": true,
    "location": {
      "lat": 12.9716,
      "lng": 77.5946,
      "address": "Koramangala, Bangalore"
    },
    "gasLevel": 95,
    "condition": "good",
    "trustScore": 92,
    "rating": 4.8,
    "totalBookings": 15,
    "createdAt": "2024-01-15T10:30:00Z"
  }
]
```

### Get Single Cylinder

**GET** `/cylinders/:cylinderId`

Get detailed information about a specific cylinder.

**Response:**
```json
{
  "id": "uuid",
  "ownerId": "uuid",
  "weight": 14.2,
  "brand": "Indane",
  "cylinderType": "domestic",
  "pricePerDay": 150,
  "depositAmount": 500,
  "isAvailable": true,
  "location": {
    "lat": 12.9716,
    "lng": 77.5946,
    "address": "Koramangala, Bangalore"
  },
  "photos": ["url1", "url2"],
  "description": "Well-maintained cylinder",
  "condition": "good",
  "gasLevel": 95,
  "lastRefillDate": "2024-03-01",
  "avgRating": 4.8,
  "totalBookings": 15
}
```

### Create Cylinder Listing

**POST** `/cylinders`

Create a new cylinder listing.

**Request Body:**
```json
{
  "ownerId": "uuid",
  "weight": 14.2,
  "brand": "Indane",
  "cylinderType": "domestic",
  "pricePerDay": 150,
  "depositAmount": 500,
  "isAvailable": true,
  "location": {
    "lat": 12.9716,
    "lng": 77.5946,
    "address": "Koramangala, Bangalore, Karnataka, 560034"
  },
  "description": "Well-maintained cylinder, recently refilled",
  "condition": "good",
  "gasLevel": 100
}
```

**Response:**
```json
{
  "id": "uuid",
  "ownerId": "uuid",
  "weight": 14.2,
  "brand": "Indane",
  "pricePerDay": 150,
  "isAvailable": true,
  "createdAt": "2024-04-16T10:30:00Z",
  "totalBookings": 0,
  "avgRating": 5.0
}
```

### Update Cylinder

**PUT** `/cylinders/:cylinderId`

Update cylinder information.

**Request Body:**
```json
{
  "pricePerDay": 175,
  "isAvailable": false,
  "description": "Updated description"
}
```

---

## Booking Management

### Create Booking

**POST** `/bookings`

Create a new cylinder booking.

**Request Body:**
```json
{
  "cylinderId": "uuid",
  "borrowerId": "uuid",
  "lenderId": "uuid",
  "startDate": "2024-04-16T00:00:00Z",
  "expectedReturnDate": "2024-04-19T00:00:00Z",
  "rentalAmount": 450,
  "escrowAmount": 500,
  "deliveryMethod": "self_pickup",
  "pickupLocation": {
    "lat": 12.9716,
    "lng": 77.5946
  }
}
```

**Response:**
```json
{
  "id": "uuid",
  "cylinderId": "uuid",
  "borrowerId": "uuid",
  "lenderId": "uuid",
  "status": "pending",
  "escrowStatus": "held",
  "rentalAmount": 450,
  "escrowAmount": 500,
  "createdAt": "2024-04-16T10:30:00Z"
}
```

### Get Booking Details

**GET** `/bookings/:bookingId`

Retrieve booking information.

**Response:**
```json
{
  "id": "uuid",
  "cylinderId": "uuid",
  "borrowerId": "uuid",
  "lenderId": "uuid",
  "status": "in_progress",
  "escrowStatus": "held",
  "startDate": "2024-04-16T00:00:00Z",
  "expectedReturnDate": "2024-04-19T00:00:00Z",
  "rentalAmount": 450,
  "escrowAmount": 500,
  "deliveryMethod": "volunteer_delivery",
  "volunteerId": "uuid",
  "createdAt": "2024-04-16T10:30:00Z",
  "updatedAt": "2024-04-16T11:00:00Z"
}
```

### Update Booking Status

**PUT** `/bookings/:bookingId/status`

Update the status of a booking.

**Request Body:**
```json
{
  "status": "completed"
}
```

**Possible Status Values:**
- `pending` - Awaiting acceptance
- `accepted` - Lender accepted
- `in_progress` - Currently active
- `delivered` - Cylinder delivered
- `completed` - Transaction complete
- `cancelled` - Booking cancelled

---

## Emergency SOS

### Create SOS Request

**POST** `/sos`

Create an emergency cylinder request.

**Request Body:**
```json
{
  "requesterId": "uuid",
  "location": {
    "lat": 12.9716,
    "lng": 77.5946,
    "address": "Koramangala, Bangalore"
  },
  "urgency": "high"
}
```

**Response:**
```json
{
  "id": "uuid",
  "requesterId": "uuid",
  "status": "active",
  "location": {
    "lat": 12.9716,
    "lng": 77.5946
  },
  "nearestLenders": [
    {
      "id": "uuid",
      "name": "John Doe",
      "distance": 0.5,
      "trustScore": 92,
      "available": true,
      "eta": 10
    }
  ],
  "expiresAt": "2024-04-16T10:35:00Z",
  "createdAt": "2024-04-16T10:30:00Z"
}
```

---

## Complaints & Support

### Create Complaint

**POST** `/complaints`

File a complaint or dispute.

**Request Body:**
```json
{
  "complainantId": "uuid",
  "bookingId": "uuid",
  "accusedId": "uuid",
  "complaintType": "non_return",
  "description": "Cylinder not returned after 7 days",
  "priority": "high"
}
```

**Complaint Types:**
- `fraud` - Fraudulent activity
- `damaged_cylinder` - Cylinder damage
- `non_return` - Cylinder not returned
- `payment_issue` - Payment problems

### Get Complaints (Admin)

**GET** `/admin/complaints?status=open`

List complaints with filters (admin only).

**Query Parameters:**
- `status` (string, optional) - Filter by status (open, under_review, resolved)

---

## Support Tickets

### Create Support Ticket

**POST** `/support/tickets`

Create a support ticket.

**Request Body:**
```json
{
  "userId": "uuid",
  "subject": "KYC verification issue",
  "description": "Unable to complete KYC verification",
  "category": "kyc",
  "priority": "medium"
}
```

**Response:**
```json
{
  "id": "uuid",
  "ticketNumber": "T12345",
  "userId": "uuid",
  "subject": "KYC verification issue",
  "status": "open",
  "category": "kyc",
  "priority": "medium",
  "createdAt": "2024-04-16T10:30:00Z"
}
```

---

## Analytics (Premium)

### Get User Analytics

**GET** `/analytics/:userId`

Get detailed analytics for a user (premium feature).

**Response:**
```json
{
  "userId": "uuid",
  "earnings": {
    "total": 45600,
    "monthly": [3200, 4100, 5800, 7200, 8900, 11400]
  },
  "bookings": {
    "total": 24,
    "monthly": [2, 3, 4, 5, 6, 4]
  },
  "trustScore": 92,
  "rating": 4.8,
  "topPerformingCylinders": [
    {
      "cylinderId": "uuid",
      "brand": "Indane",
      "bookings": 15,
      "revenue": 22500
    }
  ]
}
```

---

## Volunteer Management

### Get Volunteer Deliveries

**GET** `/volunteer/:volunteerId/deliveries`

Get list of deliveries assigned to a volunteer.

**Response:**
```json
[
  {
    "id": "uuid",
    "bookingId": "uuid",
    "volunteerId": "uuid",
    "status": "picked_up",
    "pickupLocation": { "lat": 12.9716, "lng": 77.5946 },
    "dropoffLocation": { "lat": 12.9800, "lng": 77.6000 },
    "deliveryFee": 150,
    "distanceKm": 5.2,
    "createdAt": "2024-04-16T10:00:00Z"
  }
]
```

### Update Delivery

**PUT** `/deliveries/:deliveryId`

Update delivery status and details.

**Request Body:**
```json
{
  "status": "delivered",
  "beforePhotos": ["url1", "url2"],
  "afterPhotos": ["url3", "url4"],
  "weightBefore": 14.2,
  "weightAfter": 14.1,
  "notes": "Delivery completed successfully"
}
```

---

## Error Responses

All endpoints may return the following error responses:

### 400 Bad Request
```json
{
  "error": "Invalid request data",
  "message": "Missing required field: cylinderId"
}
```

### 401 Unauthorized
```json
{
  "error": "Unauthorized",
  "message": "Invalid or missing authentication token"
}
```

### 404 Not Found
```json
{
  "error": "Resource not found",
  "message": "Cylinder with ID xyz not found"
}
```

### 500 Internal Server Error
```json
{
  "error": "Internal server error",
  "message": "An unexpected error occurred"
}
```

---

## Rate Limiting

- **Free tier**: 100 requests/minute
- **Basic tier**: 500 requests/minute
- **Premium tier**: 2000 requests/minute

Rate limit headers included in response:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1618308000
```

---

## Webhooks (Coming Soon)

Subscribe to real-time events:
- `booking.created`
- `booking.completed`
- `payment.received`
- `sos.activated`
- `complaint.created`

---

## Best Practices

1. **Always handle errors**: Check response status codes
2. **Use pagination**: For list endpoints (coming soon)
3. **Cache responses**: Where appropriate
4. **Validate input**: On client side before sending
5. **Use HTTPS**: Always in production
6. **Secure API keys**: Never expose in client code

---

## SDK (Coming Soon)

JavaScript/TypeScript SDK for easier integration:

```typescript
import { CyLenderAPI } from '@cy-lender/sdk';

const api = new CyLenderAPI({
  apiKey: 'your-api-key'
});

const cylinders = await api.cylinders.list({ available: true });
```

---

## Support

For API support, contact: support@cy-lender.in

API Status: https://status.cy-lender.in
