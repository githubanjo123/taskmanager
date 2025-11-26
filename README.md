# Task Manager App

A simple and efficient task management app built with Flutter and Supabase.

## Features

- ✅ Create, read, update, and delete tasks
- 📅 Set due dates for tasks
- 🏷️ Categorize tasks (Work, Personal, Study, etc.)
- ✔️ Mark tasks as complete/incomplete
- 🎨 Clean and responsive UI

## Tech Stack

- **Frontend:** Flutter (Web & Android)
- **Backend:** Supabase (Database + Storage)
- **State Management:** Provider

## Setup Instructions

### 1. Prerequisites
- Flutter SDK (latest stable)
- Supabase account (free tier)

### 2. Supabase Setup

1. Create a new project at [supabase.com](https://supabase.com)
2. Go to SQL Editor and run this schema:

```sql
CREATE TABLE tasks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  category TEXT NOT NULL,
  due_date TIMESTAMP WITH TIME ZONE,
  is_completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;

-- Allow all operations for now (you can add auth later)
CREATE POLICY "Allow all operations" ON tasks FOR ALL USING (true);
```

3. Get your project URL and anon key from Settings > API

### 3. Configure the App

Create `lib/config/supabase_config.dart`:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run the App

**Web:**
```bash
flutter run -d chrome
```

**Android:**
```bash
flutter run
```

## Project Structure

```
lib/
├── config/          # Configuration files
├── models/          # Data models
├── services/        # Supabase service layer
├── providers/       # State management
├── screens/         # UI screens
├── widgets/         # Reusable widgets
└── main.dart        # Entry point
```

## Deployment

### Web (Netlify)
1. Build: `flutter build web`
2. Deploy the `build/web` folder to Netlify

### Android
1. Build: `flutter build apk --release`
2. APK location: `build/app/outputs/flutter-apk/app-release.apk`

## Team Contributions

- **[Name]** - [Role & Contributions]
- **[Name]** - [Role & Contributions]
- **[Name]** - [Role & Contributions]

## License

This project is for educational purposes (System Integration and Architecture course).
