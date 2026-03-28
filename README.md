# Sneham Charity Club Management App

This repository contains:

- `backend/` - Django REST Framework backend with JWT and role-based access.
- `charity_club_flutter/` - Flutter mobile app using Provider and HTTP.

## Backend Setup (Django + DRF)

1. Create and activate a virtual environment.
2. Install dependencies:
   - `pip install -r backend/requirements.txt`
3. Run migrations:
   - `cd backend`
   - `python manage.py makemigrations`
   - `python manage.py migrate`
4. **Automatic demo users** (admin + member + house owner + sample house):
   - `python manage.py seed_demo`
   - Prints phone/password for each role. Safe to run again (resets passwords to defaults).
   - Optional env overrides: `DEMO_ADMIN_PHONE`, `DEMO_ADMIN_PASSWORD`, `DEMO_MEMBER_PHONE`, … (see `accounts/management/commands/seed_demo.py`).
5. Or create admin manually:
   - `python manage.py createsuperuser`
6. Run server:
   - `python manage.py runserver`

**One-shot:** from repo root, `bash scripts/seed_and_run.sh` (migrates, seeds demo data, starts the server).

Base API URL: `http://127.0.0.1:8000/api`

**Note:** Use **Python 3.11 or 3.12** for Django dev if you hit odd errors on **Python 3.14** (tooling/Django logging).

## Flutter Setup

1. `cd charity_club_flutter`
2. `flutter pub get`
3. Ensure backend is running and update base URL in:
   - `lib/core/app_config.dart`
4. Run app:
   - `flutter run`

## Core Features Delivered

- Phone + password login with JWT.
- Roles: `admin`, `member`, `house`.
- Admin management for members and houses.
- House payment marking and payment history.
- Notes with creator-only edit rules.
- Role-based dashboard metrics and filtered data visibility.
- Search + paid/unpaid filtering for houses.
