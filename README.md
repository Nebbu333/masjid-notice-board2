# Masjid Notice Board

A complete Flutter mobile application for displaying masjid announcements, prayer times, events, and contact information.

## Features

- **Splash Screen**: Beautiful animated splash screen with masjid logo
- **Home Screen**: Welcome banner with quick access cards to all features
- **Announcements**: View all masjid announcements with search functionality
- **Announcement Details**: Full details view for each announcement
- **Prayer Times**: Daily prayer times displayed in an elegant card layout
- **Events**: Browse upcoming masjid events with search
- **Event Details**: Complete information about each event
- **Contact Info**: Masjid contact information with clickable links
- **Settings**: Theme toggle (light/dark mode) and language selection

## Design

- **Theme**: Islamic-inspired design with blue, green, and white colors
- **UI/UX**: Clean, modern interface with smooth animations
- **Responsive**: Works on multiple screen sizes
- **Dark Mode**: Full dark theme support

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                  # Data models
│   ├── announcement.dart
│   ├── event.dart
│   ├── prayer_time.dart
│   └── masjid_info.dart
├── services/                # Mock data service
│   └── mock_data_service.dart
├── screens/                 # App screens
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── announcements_screen.dart
│   ├── announcement_details_screen.dart
│   ├── prayer_times_screen.dart
│   ├── events_screen.dart
│   ├── event_details_screen.dart
│   ├── contact_screen.dart
│   └── settings_screen.dart
├── widgets/                 # Reusable widgets
│   └── announcement_card.dart
├── theme/                   # Theme configuration
│   └── app_theme.dart
└── providers/               # State management
    └── theme_provider.dart
```

## Dependencies

- `flutter`: SDK
- `google_fonts`: Beautiful typography
- `provider`: State management
- `intl`: Internationalization
- `url_launcher`: Opening external links

## Getting Started

1. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

3. Build APK:
   ```bash
   flutter build apk
   ```

## Mock Data

All data is provided through `MockDataService`:
- Announcements: 5 sample announcements
- Events: 5 sample events
- Prayer Times: Daily prayer schedule
- Masjid Info: Contact and social media information

## Features in Detail

### Search Functionality
- Search announcements by title or description
- Search events by name, description, or location

### Pull-to-Refresh
- Refresh announcements and events lists
- Mock refresh animation

### Navigation
- Smooth transitions between screens
- Back button support
- Intuitive navigation flow

### Theme Support
- Light and dark themes
- Toggle in settings screen
- Persistent theme preference

## Notes

- All data is mock/static - no backend required
- Images use placeholder URLs from Unsplash
- Social media links are example links
- Prayer times are sample data

## License

This project is created for educational purposes.
