# GraceConnect Daily

GraceConnect Daily is a Christian devotional iOS application developed using **SwiftUI**, **SwiftData**, and the **MVVM architecture**. The app helps users strengthen their daily walk with God by organizing prayer requests, reading daily devotions, tracking spiritual growth, and saving favorite devotional content.

---

## Features

### Home Dashboard
- Personalized greeting
- Prayer progress overview
- Today's devotion
- Daily reflection
- Spiritual activity statistics

### Prayer Journal
- Create prayer requests
- Mark prayers as answered
- Track important prayers
- View prayer progress
- Persistent storage using SwiftData

### Daily Devotions
- Browse devotion library
- Search devotions
- Filter by category
- Read full devotional content
- Mark devotions as favorites
- Mark devotions as completed

### Settings
- User profile
- Reminder preferences
- Appearance preferences
- Application information
- Inspirational scripture

---

## Technologies

- Swift 6
- SwiftUI
- SwiftData
- MVVM Architecture
- NavigationStack
- TabView
- SwiftUI Components
- @Query
- @Model
- @AppStorage

---

## Project Structure

```
GraceConnectDaily
│
├── Models
├── Persistence
├── Resources
├── Services
├── Utilities
├── ViewModels
└── Views
    ├── Components
    ├── Home
    ├── Prayer
    ├── Devotions
    ├── Favorites
    └── Settings
```

---

## Architecture

The application follows the **Model–View–ViewModel (MVVM)** architecture.

- **Models** store application data.
- **Views** display the user interface.
- **ViewModels** manage business logic.
- **SwiftData** provides persistent local storage.

---

## Persistent Data

The application stores:

- Prayer Requests
- Favorite Devotions
- Completed Devotions
- User Preferences

using **SwiftData**.

---

## Accessibility

The application includes:

- SF Symbols
- Dynamic layouts
- Accessibility labels
- High contrast interface
- Large readable typography

---

## Future Improvements

- Daily notification reminders
- Bible API integration
- Cloud synchronization
- Prayer streak tracking
- Dark mode customization

---

## Author

**Amalia Bonilla**

Mobile & Web Development Using AI

triOS College

2026
