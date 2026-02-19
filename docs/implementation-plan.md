# AGROCONNECT Implementation Plan

## 1) Folder structure

```text
agroconnect/
├── mobile/                 # React Native (Expo) PWA
│   ├── app/                # Expo-style app root
│   │   ├── auth/
│   │   │   ├── screens/
│   │   │   │   ├── LoginScreen.tsx
│   │   │   │   └── OtpScreen.tsx
│   │   │   └── hooks/
│   │   │       └── useAuth.ts
│   │   ├── home/
│   │   │   ├── screens/
│   │   │   │   ├── HomeScreen.tsx
│   │   │   │   └── AdvisoryScreen.tsx
│   │   │   └── components/
│   │   │       └── AdvisoryCard.tsx
│   │   ├── scan/
│   │   │   ├── screens/
│   │   │   │   ├── ScanLeafScreen.tsx
│   │   │   │   └── ResultScreen.tsx
│   │   │   └── hooks/
│   │   │       └── useTflite.ts
│   │   ├── marketplace/
│   │   │   ├── screens/
│   │   │   │   ├── ListProduceScreen.tsx
│   │   │   │   └── ListingsScreen.tsx
│   │   │   └── components/
│   │   │       └── PriceBandCard.tsx
│   │   ├── support/
│   │   │   ├── screens/
│   │   │   │   └── HelpdeskScreen.tsx
│   │   │   └── components/
│   │   │       └── QuickReplyButton.tsx
│   │   ├── shared/
│   │   │   ├── components/
│   │   │   │   ├── BottomSheet.tsx
│   │   │   │   └── NothingButton.tsx
│   │   │   ├── hooks/
│   │   │   │   └── useOffline.ts
│   │   │   └── utils/
│   │   │       └── storage.ts
│   │   ├── navigation/
│   │   │   ├── AppNavigator.tsx
│   │   │   └── BottomTabNavigator.tsx
│   │   └── providers/
│   │       ├── AuthProvider.tsx
│   │       └── ThemeProvider.tsx
│   ├── assets/
│   │   ├── icons/
│   │   └── images/
│   └── app.json
│
├── backend/                # Node.js + Express
│   ├── src/
│   │   ├── controllers/
│   │   │   ├── authController.ts
│   │   │   ├── farmController.ts
│   │   │   ├── advisoryController.ts
│   │   │   ├── imageController.ts
│   │   │   ├── marketplaceController.ts
│   │   │   ├── notificationController.ts
│   │   │   └── analyticsController.ts
│   │   ├── routes/
│   │   │   ├── authRoutes.ts
│   │   │   ├── farmRoutes.ts
│   │   │   ├── advisoryRoutes.ts
│   │   │   ├── imageRoutes.ts
│   │   │   ├── marketplaceRoutes.ts
│   │   │   ├── notificationRoutes.ts
│   │   │   └── analyticsRoutes.ts
│   │   ├── models/         # DTOs / types
│   │   │   ├── User.ts
│   │   │   ├── Farm.ts
│   │   │   ├── Advisory.ts
│   │   │   ├── Image.ts
│   │   │   ├── Listing.ts
│   │   │   ├── Transaction.ts
│   │   │   └── Notification.ts
│   │   ├── services/
│   │   │   ├── authService.ts
│   │   │   ├── advisoryService.ts
│   │   │   ├── imageService.ts
│   │   │   ├── marketplaceService.ts
│   │   │   └── notificationService.ts
│   │   ├── utils/
│   │   │   ├── supabaseClient.ts
│   │   │   ├── logger.ts
│   │   │   └── validators.ts
│   │   ├── config/
│   │   │   └── index.ts
│   │   └── server.ts
│   ├── .env
│   └── package.json
│
├── web-admin/              # React dashboard
│   ├── src/
│   │   ├── pages/
│   │   │   ├── DashboardPage.tsx
│   │   │   ├── FarmersPage.tsx
│   │   │   ├── AdvisoryPage.tsx
│   │   │   ├── MarketplacePage.tsx
│   │   │   └── AnalyticsPage.tsx
│   │   ├── components/
│   │   │   ├── CardWidget.tsx
│   │   │   ├── FarmerTable.tsx
│   │   │   └── LineChartWidget.tsx
│   │   ├── hooks/
│   │   │   └── useApi.ts
│   │   ├── services/
│   │   │   └── apiClient.ts
│   │   ├── types/
│   │   │   └── index.ts
│   │   └── App.tsx
│   ├── public/
│   └── package.json
│
└── supabase/
    ├── migrations/
    │   └── 000001_init.sql
    └── seed.sql
```

## 2) Supabase schema

Schema source of truth is in `supabase/migrations/000001_init.sql`.

## 3) REST API endpoint list

Endpoint catalog is maintained in `backend/docs/api-endpoints.md`.
