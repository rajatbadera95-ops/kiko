# Kiko Food Delivery App

Kiko is a full-featured, EatClub/Swiggy-inspired multi-brand food delivery customer application. It provides a rich and responsive Material 3 UI on the frontend, powered by a robust Serverpod backend with a PostgreSQL database.

## Features

- **Multi-Brand Cart**: Order from multiple restaurant brands in a single cart, grouped logically.
- **Kiko Club Membership**: Real-time savings calculation (e.g., flat 30% off, free delivery and packaging) applied directly in the cart.
- **Smart Discovery**: "What's on your mind?" food categories and nearby restaurant fetching based on the user's GPS location.
- **Categorized Menus**: Detailed menu screens filtering by Veg/Non-veg, Price sort, and highlighting 'Chef's Special' or 'Bestseller' items with calorie and serving information.
- **Item Customizations**: Bottom-sheet customization (size, base, add-ons) tailored to the dish before adding to the cart.
- **Robust Checkout**: Complete bill breakdown, donation options, cutlery preferences, chef instructions, and coupon application (strictly rate-limited to 2 coupons per order).
- **Multiple Payment Options**: Support for UPI, Wallets, Cards, Net Banking, and COD.
- **Live Order Tracking**: Dotted-line route map visualization connecting the restaurant to the user's location with an animated rider, ETA updates, and an active "Pay Online Now" button for COD orders.
- **Authentication**: Phone number and OTP-based authentication with strict retry rate-limiting (max 5 OTP attempts).

## Tech Stack

- **Frontend**: Flutter (Dart) using Material 3 UI design patterns.
- **Backend**: Serverpod 4.1.2 (Dart) with generated PostgreSQL schemas and typed client libraries.
- **Database**: PostgreSQL (managed via Serverpod Migrations).
- **Location**: `geolocator` and `geocoding` packages for real-time user GPS tracking and address resolution.

## Project Structure

This monorepo contains three main packages:

*   `kiko_flutter/`: The Flutter frontend customer app.
*   `kiko_server/`: The Serverpod backend, holding endpoints, DB models (`.spy.yaml`), and logic.
*   `kiko_client/`: Auto-generated client library used by `kiko_flutter` to communicate with `kiko_server` via typed RPC endpoints.

## Getting Started

### Prerequisites
- Dart SDK `^3.12.2`
- Flutter SDK `^3.44.4`
- Serverpod CLI `4.1.2`
- Docker (for the local PostgreSQL database managed by Serverpod)

### Running the Backend

1. Navigate to the server directory:
   ```bash
   cd kiko_server
   ```
2. Start the Serverpod runner (which handles the database, code generation, and hot-reload):
   ```bash
   serverpod runner start
   ```

### Running the Frontend

1. Navigate to the flutter app directory:
   ```bash
   cd kiko_flutter
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```
   *(Note: For testing on a physical Android device, you may need to configure the `SERVER_URL` using `--dart-define=SERVER_URL=http://<YOUR_LOCAL_IP>:8080/`)*

## Building for Release (Android)

To build a production-ready APK:

```bash
cd kiko_flutter
flutter build apk --release
```
The output APK will be located at `kiko_flutter/build/app/outputs/flutter-apk/app-release.apk`.
