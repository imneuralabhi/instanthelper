# InstantHelper (Pronto)

InstantHelper is a Flutter + Spring Boot on-demand home services app with customer and worker experiences.

## Requirements

- Flutter SDK (stable)
- Java 17+ (for backend)
- Android Studio or VS Code (optional)

## Setup

Frontend:

```bash
flutter pub get
```

Backend:

```bash
cd backend
mvn spring-boot:run
```

Notes:

- Create a local `.env` as needed for secrets. It is intentionally not committed.
- Backend config lives in `backend/src/main/resources/application.properties`.

## Run

```bash
flutter run
```

## Build (Android)

```bash
flutter build apk
```

## Contributing

1. Fork the repo and create a feature branch.
2. Keep changes focused and add tests where applicable.
3. Open a pull request with a clear description.

## Contributors

- Abhimanyu (imneuralabhi)

---

# Pronto - Production App Generation Prompt

Use this prompt inside your IDE or AI builder to generate architecture, APIs, authentication, deployment configs, and production-ready structure for a complete on-demand home services platform.

---

# PRONTO - FINAL PRODUCTION LEVEL APP GENERATION PROMPT

Build a complete production-ready cross-platform mobile application named Pronto, an on-demand home services platform similar to Urban Company with separate Customer and Worker experiences inside the same app.

The application must feel like a real funded startup product ready for:

- Google Play Console release
- Real-world users
- Scalable backend
- Production deployment
- Investor demo
- Portfolio showcase

---

# TECH STACK (STRICTLY FOLLOW)

## FRONTEND

Use:

- Flutter
- Dart
- Clean Architecture
- Responsive UI
- Reusable widgets
- Riverpod OR Provider for state management
- GoRouter for navigation
- Dio for API calls
- Freezed + Json Serializable for models
- Flutter Secure Storage for JWT tokens

## BACKEND

Use:

- Spring Boot
- Spring Security
- JWT Authentication
- REST APIs
- Layered architecture
- CRUD APIs
- DTO pattern
- Role-based authentication
- Global exception handling
- Validation handling

Backend structure:

- Controller Layer
- Service Layer
- Repository Layer
- Security Layer
- DTO Layer
- Entity Layer

## DATABASE

Use:

- PostgreSQL

Requirements:

- Proper relational schema
- Foreign key relationships
- Booking tables
- Worker tables
- Customer tables
- Ratings
- Wallet
- Transactions
- Referrals
- Notifications

## FILE STORAGE

Use:

- Cloudinary

Store:

- Profile images
- Worker documents
- Service images
- Completion photos

## NOTIFICATIONS

Use:

- Firebase Cloud Messaging (FCM)

Notifications for:

- OTP
- Booking updates
- Worker assigned
- Payments
- Referral rewards
- Promotions
- Chat notifications

## DEPLOYMENT

Backend deployment:

- Render OR Railway

Requirements:

- Production environment variables
- Docker-ready configuration
- PostgreSQL cloud deployment
- Secure deployment configs
- CORS setup
- HTTPS support

## APP RELEASE

Prepare app for:

- Google Play Console release
- Production signing
- App bundle generation
- Release mode optimization
- Splash screen
- App icon
- Permissions handling
- Privacy policy ready structure

---

# APP FLOW

1. Splash Screen
2. Onboarding
3. Role Selection
4. Authentication
5. Main Dashboard
6. Booking System
7. Live Tracking
8. Payments
9. Ratings and Reviews
10. Profile and Settings

---

# ROLE SELECTION SCREEN

IMPORTANT: This screen must appear BEFORE login.

Options:

- Continue as Customer
- Continue as Worker

Store role locally.

Use:

- Premium modern UI
- Rounded cards
- Smooth animations
- Modern illustrations
- Soft green color palette

---

# CUSTOMER AUTHENTICATION

Customer login must ONLY use:

- Mobile Number
- OTP Verification

Features:

- JWT token generation
- Token refresh handling
- Session persistence
- Auto login
- Resend OTP timer
- Proper validation
- Secure APIs

---

# WORKER AUTHENTICATION

Worker login must use:

- Worker Unique ID
- Password

Demo credentials:

- Worker ID: WRK1024
- Password: pronto123

Features:

- JWT authentication
- Role-based authorization
- Session persistence
- Secure login

---

# UI DESIGN REQUIREMENTS

Design inspired by:

- Urban Company
- Airbnb
- Swiggy
- Modern Dribbble UI

Use:

- White background
- Soft green primary color
- Rounded corners
- Minimal premium UI
- Smooth animations
- Elegant typography
- Card-based layouts
- Skeleton loaders
- Shimmer effects

---

# CUSTOMER HOME SCREEN

Top Header:

- Location selector
- Greeting text
- Notification icon
- Wallet icon
- Referral or gift icon

IMPORTANT: Remove large wallet card completely. Wallet should only appear as a small icon beside notifications.

---

# WALLET FEATURES

Wallet screen:

- Current balance
- Cashback
- Add money
- Transaction history

---

# REFERRAL FEATURES

Gift icon opens:

- Referral code
- Invite friends
- Reward history
- Share functionality

---

# SEARCH SYSTEM

Features:

- Instant search suggestions
- Service autocomplete
- Recent searches
- Voice search optional

---

# OFFER BANNER

Features:

- Auto slider carousel
- Backend-driven offers
- Animated cards
- CTA buttons

---

# LIVE STATUS CARD

Below offer banner add:

- Worker availability
- Estimated arrival time
- Live online status
- Pulse animation

Example: "Professionals available in 15 mins"

---

# SERVICES SECTION

Categories:

- Cleaning
- Laundry
- Repairs
- Plumbing
- Electrician
- Pest Control
- Beauty
- AC Repair

Service cards should include:

- Image
- Title
- Rating
- Price
- Quick booking button

---

# BOOKING SYSTEM

Complete production booking flow:

1. Select service
2. Select date
3. Select slot
4. Add address
5. Payment
6. Confirmation

Features:

- Real-time slot availability
- Booking status timeline
- Booking history
- Coupon system
- Notes section

---

# LIVE TRACKING

Features:

- Worker live location
- ETA updates
- Booking timeline
- Call or chat worker
- Status updates

Statuses:

- Requested
- Accepted
- On the way
- Arrived
- In progress
- Completed

---

# REAL-TIME CHAT

Features:

- Customer to worker chat
- Push notifications
- Read receipts
- Typing indicator
- Image sharing

---

# PAYMENT SYSTEM

Prepare architecture for:

- Razorpay
- Stripe

Methods:

- UPI
- Card
- Wallet
- COD

---

# CUSTOMER PROFILE

Features:

- Edit profile
- Addresses
- Booking history
- Wallet
- Referrals
- Notifications
- Payments
- Help center
- Logout

---

# WORKER DASHBOARD

Worker UI must be completely different.

Features:

- Earnings dashboard
- Assigned jobs
- Availability toggle
- Job history
- Ratings
- Wallet
- Withdrawals
- Verification status

---

# WORKER JOB FLOW

Features:

- Accept or reject jobs
- Start task
- End task
- Upload work photos
- Mark completed
- Customer ratings

---

# SPRING SECURITY REQUIREMENTS

Implement:

- JWT authentication
- Role-based access
- Secure endpoints
- Authentication filters
- Password encryption
- Refresh token support
- CORS configuration
- Secure APIs

Roles:

- ROLE_CUSTOMER
- ROLE_WORKER
- ROLE_ADMIN

---

# DATABASE DESIGN

Create production-grade PostgreSQL schema for:

- Users
- Workers
- Services
- Bookings
- Wallets
- Transactions
- Notifications
- Reviews
- Referrals
- Addresses

Use:

- Proper indexing
- Relationships
- Constraints
- Audit timestamps

---

# CLOUDINARY INTEGRATION

Features:

- Upload profile photos
- Worker verification docs
- Service images
- Booking completion images

Optimize:

- Compression
- Secure URLs
- CDN delivery

---

# FIREBASE REQUIREMENTS

Use Firebase for:

- Push notifications
- Analytics
- Crash reporting

---

# PERFORMANCE REQUIREMENTS

Must feel extremely smooth.

Implement:

- Lazy loading
- Pagination
- Caching
- Optimized API calls
- Retry handling
- Skeleton loading
- Error boundaries
- Offline handling basics

---

# FOLDER STRUCTURE

FRONTEND:

lib/
core/
features/
shared/
services/
models/
providers/
widgets/
utils/
theme/
routes/

BACKEND:

controller/
service/
repository/
security/
dto/
entity/
config/
exception/
utils/

---

# CODE QUALITY

Requirements:

- Production-level architecture
- Clean code
- Modular structure
- Proper comments
- Environment configs
- No hardcoded secrets
- Reusable widgets or components
- Exception handling everywhere

---

# DEPLOYMENT REQUIREMENTS

Backend deployment on:

- Render OR Railway

Prepare:

- application.properties configs
- Environment variables
- PostgreSQL cloud connection
- Production builds
- Docker-ready structure

---

# PLAY STORE RELEASE REQUIREMENTS

Prepare:

- Signed APK or AAB
- Release configuration
- Production app icon
- Splash screen
- Permissions
- Optimized assets
- Privacy policy structure
- App versioning

---

# FINAL EXPECTATION

The final app must:

- Look production-ready
- Work smoothly
- Follow scalable architecture
- Support Android and future iOS release
- Feel like a real startup app
- Have proper backend integration
- Have realistic mock data if backend unavailable
- Include all loading, empty, and error states

DO NOT generate a basic prototype.

Generate a fully scalable commercial-grade application architecture with premium UI and UX and production-ready backend integration.
