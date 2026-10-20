# AGROCONNECT API Endpoint List (REST)

Base URL: `https://api.agroconnect.example.com/v1`

## Auth
- `POST /auth/register` – Register farmer with mobile number.
- `POST /auth/verify-otp` – Verify OTP and complete registration/login.
- `POST /auth/login` – Login existing user with phone + OTP.
- `GET /auth/me` – Get current user profile and role.

## Farms
- `POST /farms` – Create a new farm profile for the logged-in user.
- `GET /farms` – List all farms belonging to the current user.
- `GET /farms/:id` – Get details of a specific farm.
- `PUT /farms/:id` – Update an existing farm profile.

## Advisory (AI-driven crop advisory)
- `POST /advisories/generate` – Trigger AI-based advisory generation for a farm.
- `GET /advisories` – List advisories for the current user’s farms.
- `GET /advisories/:id` – Get a specific advisory detail.

## Images & pest/disease diagnosis
- `POST /images/upload` – Upload a leaf/fruit image and store metadata.
- `GET /images` – List all images uploaded by the current user.
- `GET /images/:id` – Get a specific image and its diagnosis result.

> On-device TFLite runs locally; server stores metadata and inference results.

## Marketplace (mandi module)
- `POST /listings` – Create a new produce listing (crop, quantity, expected price).
- `GET /listings` – List nearby active listings, filtered by crop and location.
- `GET /listings/:id` – Get details of a specific listing.
- `PUT /listings/:id/status` – Update listing status (`active | sold | expired`).

## Transactions
- `POST /transactions` – Log a completed sale (price, quantity, buyer info).
- `GET /transactions` – List all transactions for the current user.

## Notifications
- `GET /notifications` – List all notifications for the current user.
- `PUT /notifications/:id/read` – Mark a notification as read.
- `POST /notifications/broadcast` – Admin-only weather, price, or scheme alerts.

## Admin / analytics
- `GET /analytics/farmers` – Count and basic stats of active farmers.
- `GET /analytics/advisory-adoption` – Advisory adoption rate.
- `GET /analytics/income-trends` – Average income uplift and yield trends.
- `GET /analytics/transactions` – Aggregated transaction statistics for dashboard widgets.
