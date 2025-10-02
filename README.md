# Photography Studio App 📸

A simple Flutter app created in Flutlab to showcase Photography Studio services.

## Features
- Home page with welcome message
- Services page with different photography packages
- Booking form with Cupertino input fields and date picker
- Portfolio page using `flutter_staggered_grid_view` (third-party package)
- About page with studio details

## Project Structure
- `models/` → (future use for data classes)
- `views/` → app pages (Home, Services, Booking, Portfolio, About)
- `widgets/` → reusable components (ServiceCard)
- `services/` → placeholder for backend logic or mock data

## Why this arrangement?
- Keeps code modular and easy to maintain.
- Each screen is separated inside `views/`.
- Reusable widgets avoid long widget trees.
- Ready for future scalability.

## Tools
- Flutter SDK
- Flutlab Online IDE
- Package: `flutter_staggered_grid_view`
