# ClockWise: Smart Time Management App

A modern, clean, and fast Flutter web application focused on essential productivity tools.

## 🔐 Authentication & User Management

- **User Registration**: Sign up with email and password
- **User Login**: Secure authentication with Supabase
- **Profile Management**: Update display name and profile information
- **Profile Picture Upload**: Upload and display custom avatar images
- **Persistent Sessions**: Stay logged in across browser sessions
- **Secure Logout**: Clean session termination

## 🎯 Features

### 1. Task Management
- Add new tasks with a simple dialog
- Mark tasks as completed with smooth animations
- Delete tasks with swipe gestures
- Real-time UI updates (AJAX-style)
- Visual feedback with gradient borders

### 2. Pomodoro Focus Timer
- **Work session**: 25 minutes
- **Short break**: 5 minutes
- **Long break**: 15 minutes (after 4 work sessions)
- Auto-switch between sessions
- Clean circular progress indicator
- Start / Pause / Reset controls
- Session counter tracking

### 3. Calendar View
- Monthly calendar with smooth navigation
- Previous/Next month transitions
- Add events to specific dates
- Visual indicators for days with events
- Selected date highlighting
- Event list for selected day

### 4. Notifications
- Simple notification list with unread counter
- Mark notifications as read
- Delete notifications with swipe gestures
- Trash/restore functionality
- Separate tabs for active and deleted notifications
- Real-time UI updates

### 5. Analytics
- Weekly productivity overview
- Completed tasks counter
- Pomodoro sessions completed
- Interactive pie chart for task progress
- Bar chart for weekly focus sessions
- Beautiful gradient stat cards

## 🎨 Design Features

- **Clean & Minimal**: Productivity-focused interface
- **Gradient Elements**: Beautiful gradients throughout the UI
- **Light Theme**: Optimized for readability
- **Smooth Animations**: Micro-animations and transitions
- **Responsive**: Fully responsive for web browsers
- **Dynamic Behavior**: AJAX-style async updates without page reloads

## 📱 Pages

1. **Splash Screen** - 3-second branding with fade animation
2. **Login/Signup** - User authentication pages
3. **Home Dashboard** - Quick stats, actions, and task list
4. **Focus Timer** - Pomodoro timer with circular progress
5. **Calendar** - Monthly view with event management
6. **Notifications** - Alert management with trash functionality
7. **Analytics** - Visual productivity insights
8. **Profile** - User profile with avatar upload

## 🏗️ Architecture

- **State Management**: Provider pattern
- **Backend**: Supabase (PostgreSQL database, Authentication, Storage)
- **Organized Structure**:
  - `pages/` - All app screens
  - `widgets/` - Reusable UI components
  - `models/` - Data models
  - `providers/` - State management
  - `config/` - Configuration files
- **Database**: PostgreSQL via Supabase
- **Storage**: Supabase Storage for avatar images
- **Auth**: Supabase Authentication
- **Async Updates**: Real-time AJAX-style interactions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.1 or higher)
- Chrome browser (for web)
- Supabase account (free tier available)

### Installation

1. Clone the repository

2. **Setup Supabase** (REQUIRED):
   - Follow the detailed guide in `SUPABASE_SETUP.md`
   - Create a Supabase project
   - Setup database tables and storage
   - Update `lib/config/supabase_config.dart` with your credentials

3. Install dependencies:
```bash
flutter pub get
```

4. Run the app:
```bash
flutter run -d chrome
```

## 📦 Dependencies

- `provider: ^6.1.1` - State management
- `intl: ^0.19.0` - Date formatting
- `fl_chart: ^0.69.0` - Charts and graphs
- `supabase_flutter: ^2.5.6` - Supabase client for Flutter
- `file_picker: ^8.0.0+1` - File/image picker for web
- `image_picker: ^1.0.7` - Image selection

## 🎨 Color Palette

- Primary: `#667eea` → `#764ba2` (Purple gradient)
- Success: `#43e97b` → `#38f9d7` (Green gradient)
- Accent: `#f093fb` → `#f5576c` (Pink gradient)
- Info: `#4facfe` → `#00f2fe` (Blue gradient)

## 💡 Usage Tips

- **Sign Up**: Create an account with email and password
- **Login**: Access your personalized dashboard
- **Upload Avatar**: Tap the camera icon on your profile picture
- **Add Tasks**: Tap the "Add Task" button on the home screen
- **Complete Tasks**: Tap the circle icon next to any task
- **Delete Tasks**: Swipe left on any task
- **Start Focus**: Navigate to Focus Timer and tap "Start"
- **Add Events**: Select a date in Calendar and tap the + icon
- **Manage Notifications**: Swipe to delete or mark as read
- **Edit Profile**: Update your display name in the Profile tab

## 🌟 Key Features

- ✅ Full user authentication with Supabase
- ✅ Profile picture upload to cloud storage
- ✅ Secure database for user data
- ✅ Smooth, reactive UI updates
- ✅ Beautiful gradient designs
- ✅ Professional and polished interface
- ✅ Fast and lightweight
- ✅ Easy to use and intuitive
- ✅ Real-time data synchronization

## 🗄️ Database Schema

### profiles table
```sql
- id (UUID, Primary Key)
- email (TEXT)
- display_name (TEXT)
- avatar_url (TEXT)
- created_at (TIMESTAMP)
```

### Storage Buckets
- `avatars/` - User profile pictures

## 🔒 Security

- Row Level Security (RLS) enabled on all tables
- Users can only access their own data
- Secure file upload with user-specific folders
- JWT-based authentication
- HTTPS encryption for all requests

---

Built with ❤️ using Flutter

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
