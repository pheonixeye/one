# ProKliniK-One

> Multi-tenant, bilingual (English / Arabic) clinic management SaaS built with Flutter Web and PocketBase.

ProKliniK-One covers the day-to-day running of a clinic: patients, appointments and visits, a full clinical encounter workspace, prescriptions and printing, forms, bookkeeping, inventory, staff permissions, notifications, and a public patient portal.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Environment Configuration](#environment-configuration)
- [Backend & Data Model](#backend--data-model)
- [Project Status & Quality](#project-status--quality)
- [Detailed Analysis](#detailed-analysis)

---

## Overview

- **Product:** ProKliniK-One — online clinic management system.
- **Platform:** Flutter Web (PWA-enabled), responsive for desktop and mobile layouts, RTL support for Arabic.
- **Tenancy:** Each organization gets its own PocketBase data server endpoint (`organization.pb_endpoint`) and S3 storage configuration; authentication, organizations, constants, and subscription records live on a central PocketBase server.
- **Current state:** Core clinical workflow is implemented and in use; contracts/bookkeeping integration, subscription payments, and several exports are still in progress. See [Project Status & Quality](#project-status--quality) and [`analysis.html`](analysis.html).

---

## Features

### Implemented

- **Authentication & accounts**
  - Email/password login, remember-me token refresh, forgot-password reset email, change password, logout.
  - Role/permission system (`SuperAdmin`, `Admin`, `User`, plus granular permissions) with UI guards.
  - Assistant account management (add, rename, activate/deactivate, permission toggles).
  - Doctor directory with activation control (account creation handled by the account manager).
- **Patients**
  - Paginated patient list, search by name or phone, create/edit patient profile.
  - Patient actions: add visit, previous visits, patient ID card with QR (print/download), patient forms, documents (S3 upload/view/download), call / WhatsApp / email shortcuts.
  - Automatic patient portal link generation (short link + SMS).
- **Appointments & visits**
  - Today's visits dashboard per clinic with realtime PocketBase updates.
  - Visit status, type, progress, referral, shift reschedule, entry number, and discounts.
  - New visit dialog with clinic, doctor, schedule, date, shift, contract, referral, comments, duplicate check; auto-creates visit data and bookkeeping entries.
  - QR scanning for patient lookup.
  - Visit history table with date range, superadmin filters (doctor / clinic / referral), receipts (PDF), documents, and visit details.
- **Clinical encounter workspace**
  - Progress notes (SOAP) with create/edit/delete, diagnosis, paginated loading.
  - Previous-visit summary (diagnosis, drugs, labs, radiology, procedures).
  - Forms builder (forms + fields), patient form assignment/filling, forms displayed in clinical notes.
  - Drawing board / visual sheets saved to patient documents.
  - Drugs with dose text and presets; labs and radiology with presets.
  - Procedures with bookkeeping entries; supplies with stock validation and automatic stock movements.
  - Prescription composer over the clinic letterhead image (drag/resize/scale fields), save to S3, print preview.
- **Clinics & catalogs**
  - Clinic CRUD (create/edit, activate/deactivate), fees and follow-up duration, schedule and shifts, prescription letterhead image, clinic inventory, doctor assignment, booking link sharing.
  - Per-doctor profile setup catalogs: drugs, labs, radiology, procedures, supplies, document types, referrals.
  - Presets for drugs, labs, and radiology.
- **Finance & inventory**
  - Bookkeeping views (detailed table, folded per-visit view, other operations), date range, manual entries, print/preview, discounts.
  - Patient contracts (booking application / insurance company) with contract picker on new visits and contract-aware entries on visit creation.
  - Supply movements (incoming/outgoing/internal transfer), table view, date filter, printing, inventory updates.
- **Communication & notifications**
  - In-app notification center with realtime updates and per-user read state.
  - Firebase Cloud Messaging push: foreground overlays, token registration, staff notifications for visit/clinical/billing events, clinic call menu.
  - SMS integration for portal links and booking confirmations.
- **Public site & patient portal**
  - Marketing landing page (hero, features, pricing, FAQ, contact form, privacy policy).
  - Public patient portal: booking flow (patient lookup/create, clinic/date/shift selection, entry number, confirmation QR) and patient view (visits, documents, new appointment).
- **Settings & utilities**
  - Receipt info presets, notification permission status, app logo and notification sound uploads, language switch, share booking link, changelog, logout.
  - Bilingual localization (English/Arabic) with RTL and Arabic numerals.
  - Subscription status view (active / grace / inactive) with expiry warning.

### In Progress / Known Gaps

- **Contracts & bookkeeping:** visit update/cancellation bookkeeping entries, doctor contracts API/UI, reclaimables reports, contract calculation fixes, referral-based bookkeeping filtering, graphs/income-expense filters.
- **Subscription payments:** online plan selection, X-Pay payment link generation, payment callback/transaction processing, and subscription-based feature gating are not active yet.
- **Patient portal booking:** current booking formulation uses an unfinished `contract_id` value and entry numbering does not account for shifts.
- **Excel export:** workbook generation exists but the returned bytes are not downloaded by the browser.
- **Registration:** no self-service sign-up screen (only login + contact sales).
- **WhatsApp integration:** API/provider/models are currently commented out.
- **Security hardening:** API rules on tenant PocketBase instances must be locked down before production; see the security findings in [`analysis.html`](analysis.html).

---

## Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter 3.38.7 (managed with FVM) |
| Platform | Web (PWA manifest + service worker) |
| State management | `provider` (`ChangeNotifier`) |
| Routing | `go_router` nested shells (`StatefulShellRoute`, `ShellRoute`) |
| Backend | PocketBase (`pocketbase` Dart SDK) — central + per-org instances |
| Auth | PocketBase auth collection (`users`) |
| Realtime | PocketBase collection subscriptions |
| Push notifications | Firebase Cloud Messaging (`firebase_core`, `firebase_messaging`) |
| File storage | S3-compatible storage via `s3_dart_lite` + PocketBase file fields |
| PDF / printing | `pdf`, `printing` |
| Spreadsheets | `excel` |
| Localization | `flutter_localizations` + generated ARB localizations (`en`, `ar`) |
| Other | `qr_flutter`, `mobile_scanner`, `flutter_drawing_board`, `screenshot`, `image_picker`, `file_picker`, `cached_network_image`, `just_audio`, `shared_preferences`, `http`, `uuid`, `equatable`, `intl` |

---

## Architecture

### Runtime Topology

```
┌───────────────────────────────────────────────────────────┐
│                    Flutter Web App                         │
│  Provider (state) · go_router (shells + guards) · S3/lib   │
└───────────────┬─────────────────────────┬─────────────────┘
                │                         │
                │ auth / org / constants  │ tenant clinical data
                ▼                         ▼
   ┌────────────────────────┐   ┌─────────────────────────────┐
   │ Central PocketBase     │   │ Tenant PocketBase (per org)  │
   │ PB_URL                 │   │ organization.pb_endpoint     │
   │                        │   │                              │
   │ users, organizations,  │   │ patients, visits, visits_data│
   │ constants (types,      │   │ clinics, forms, progress notes│
   │ statuses, permissions, │   │ bookkeeping, supplies,        │
   │ plans), subscriptions, │   │ contracts, notifications,     │
   │ doctors, specialities, │   │ documents, presets ...        │
   │ home_forms             │   │                              │
   └────────────────────────┘   └─────────────────────────────┘
                │                         │
                │                         ├──► S3 bucket (patient documents)
                │                         ├──► Firebase Cloud Messaging
                └─────────────────────────┴──► Kutt / SMS / notification services
```

- `PocketbaseHelper.pbBase` — static client for `PB_URL`; used for authentication, organization lookup, constants, subscriptions, doctors, specialities, public forms.
- `PocketbaseHelper.pbData` — initialized after login from `organization.pb_endpoint`; used for all tenant clinical and financial data.
- `PocketbaseHelper.pbPortal` — unauthenticated client for the public patient portal (resolves the tenant endpoint from `org_id`).
- API wrappers live in `lib/core/api/`, return `ApiResult<T>` (`ApiDataResult` / `ApiErrorResult`) or throw depending on the module.
- Providers in `lib/providers/` hold screen state and orchestrate API calls, realtime subscriptions, and domain transformers.
- Domain side effects (bookkeeping entries, stock movements, notification formatting) are centralized in `lib/core/logic/`.

### App Layers

```
lib/
├── main.dart                 Bootstrap (Firebase, prefs, fonts, providers)
├── router/                   go_router configuration, guards, route params
├── pages/                    Feature screens, dialogs, widgets
├── providers/                ChangeNotifier state + providers list
├── core/
│   ├── api/                  PocketBase clients and API wrappers
│   ├── logic/                Bookkeeping / supply / notification logic
│   └── localization/         Generated localizations
├── models/                   Data models, DTOs, enums
├── widgets/                  Shared widgets and overlays
├── extensions/, functions/, utils/, theme/, constants/, assets/
```

---

## Getting Started

### Prerequisites

- [FVM](https://fvm.app/) with Flutter **3.38.7** (pinned in `.fvmrc`).
- Google Chrome (or another Chromium-based browser) for web development.
- Access to the PocketBase servers and S3-compatible storage used by the app.

### Install dependencies

```bash
fvm install
fvm flutter pub get
```

### Run (development)

The app reads configuration at compile time via `String.fromEnvironment`, so pass `.env` with `--dart-define-from-file`:

```bash
fvm flutter run -d chrome \
  --web-port 5656 \
  --dart-define-from-file=.env
```

`web_dev_config.yaml` currently configures a local server on `localhost:5656`.

### Build (production)

```bash
fvm flutter build web --release --dart-define-from-file=.env
```

### Static analysis & localization

```bash
fvm flutter analyze --no-pub
fvm flutter gen-l10n
```

> Localization source files are `assets/lang/app_en.arb` and `assets/lang/app_ar.arb`; generated files are written to `lib/core/localization/`.

---

## Environment Configuration

Create a `.env` file in the project root (ignored by git). Do **not** commit real credentials. Required/used keys:

| Variable | Purpose |
|---|---|
| `PB_URL` | Central PocketBase server URL (auth, organizations, constants) |
| `APP_URL` | Public app URL (patient portal / booking links) |
| `APPLICATION_NAME` | Display name in app bars and titles |
| `APP_VERSION` | Displayed version label (keep in sync with `pubspec.yaml`) |
| `VAPID_KEY` | Firebase Cloud Messaging web VAPID key |
| `FCM_NOTIFICATION_URL` | External FCM notification sending endpoint |
| `SMS_NOTIFICATION_URL` | External SMS sending endpoint |
| `KUTT_URL` / `KUTT_API_KEY` | Kutt URL shortener endpoint + API key |
| `WA_URL`, `WA_USER`, `WA_PASSWORD`, `WA_NOTIFICATION_URL` | WhatsApp integration settings (currently unused/commented in code) |
| `NOTIFICATIONS_URL`, `NOTIFICATIONS_USERNAME`, `NOTIFICATIONS_PASSWORD` | Notification service settings |

Example `.env` (placeholders only):

```dotenv
PB_URL=https://your-central-pocketbase.example
APP_URL=https://your-app.example
APPLICATION_NAME=ProKliniK-One
APP_VERSION=0.4.0
VAPID_KEY=your-vapid-key
FCM_NOTIFICATION_URL=https://your-fcm-service/notify
SMS_NOTIFICATION_URL=https://your-sms-service/notify
KUTT_URL=https://your-shortener.example
KUTT_API_KEY=your-kutt-api-key
```

> Note: `APP_VERSION` in the local `.env` currently differs from `pubspec.yaml` (`1.0.0+1`); align them when releasing.

---

## Backend & Data Model

- **Central PocketBase (`PB_URL`)** stores:
  - `users` (auth, FCM tokens, permissions, account type), `organizations` (members, `pb_endpoint`, `activity`, S3 credentials), `account_types`, `visit_status`, `visit_type`, `plans`, `patient_progress_status`, `app_permissions`, `doctors`, `specialities`, `subscriptions`, `home_forms`.
- **Tenant PocketBase (`kz-pb.prkln.app` for the inspected organization)** stores 31 app collections:
  - Clinical: `patients`, `visits`, `visit__data`, `visit__formdata`, `patient__formdata`, `patient__progress__notes`, `patient__documents`, `doctors`, `referrals`, `forms`, `forms__fields`, `presets`, `clinical__forms` (unused), `portal_bookings` (legacy/unused).
  - Clinic & catalog: `clinics`, `clinic__supplies`, `supplies`, `supply__movements`, `drugs`, `labs`, `rads`, `procedures`, `documents`, `reciept_info`, `blobs`.
  - Financial & communication: `bookkeeping`, `contracts`, `doctor__contracts` (schema only), `notifications`, `log` (unused).
- Schema and API rules are managed outside the repository (PocketBase admin/migrations not included).
- **Security note:** In the inspected tenant instance, nearly every collection currently has public API rules, and permissions are enforced only in the client. Lock down collection rules and tenant access before deploying to production. Full details are in [`analysis.html`](analysis.html).

---

## Project Status & Quality

- **Codebase size:** ~70,600 lines across 463 Dart files (~63k excluding generated localizations).
- **Static analysis:** `fvm flutter analyze --no-pub` passes with 0 errors; 5 findings (4 warnings, 1 info) — mostly unused symbols in the bookkeeping transformer and one `avoid_print`.
- **Tests / CI:** none currently in the repository.
- **Most active WIP areas:** contracts and bookkeeping, subscription payments, prescription/clinical refinements.
- **Known critical fixes needed:** public tenant PocketBase rules, patient creation DOB parsing, doctor-role visit history filtering, contracts list initialization, clinic edit overwriting attributes, portal booking contract id, visit-update bookkeeping, procedure removal bookkeeping, Excel download, async supply movement mutations.
- **Recent commits** focus on contract-aware bookkeeping, drug/lab/rad presets, progress notes/SOAP, prescription layout, and visit UI refactors.

---

## Detailed Analysis

A full, self-contained report with database schema/counts, feature inventory, architecture review, bugs, pending work, and a recommended roadmap is available at:

**[`analysis.html`](analysis.html)**
