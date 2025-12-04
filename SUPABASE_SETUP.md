# Supabase Setup Guide for ClockWise

## Step 1: Create Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or login
3. Click "New Project"
4. Fill in:
   - **Name**: ClockWise
   - **Database Password**: (create a strong password)
   - **Region**: Choose closest to you
5. Click "Create new project"
6. Wait for project to be ready (~2 minutes)

## Step 2: Get Your Credentials

1. In your Supabase dashboard, go to **Settings** → **API**
2. Copy these values:
   - **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - **anon public** key (long string starting with `eyJ...`)

## Step 3: Update Config File

Open `lib/config/supabase_config.dart` and replace:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

With your actual values:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'https://xxxxx.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
}
```

## Step 4: Create Database Table

1. In Supabase dashboard, go to **SQL Editor**
2. Click "New Query"
3. Paste this SQL:

```sql
-- Create profiles table
CREATE TABLE profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  email TEXT NOT NULL,
  display_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Create policies
CREATE POLICY "Users can view their own profile"
  ON profiles FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update their own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Users can insert their own profile"
  ON profiles FOR INSERT
  WITH CHECK (auth.uid() = id);
```

4. Click "Run" to execute

## Step 5: Create Storage Bucket

1. In Supabase dashboard, go to **Storage**
2. Click "Create a new bucket"
3. Name it: `avatars`
4. Make it **Public** (toggle on)
5. Click "Create bucket"

## Step 6: Set Storage Policies

1. Click on the `avatars` bucket
2. Go to **Policies** tab
3. Click "New Policy"
4. Select "Custom policy"
5. Add these policies:

**Policy 1: Allow authenticated users to upload**
```sql
CREATE POLICY "Allow authenticated uploads"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'avatars' AND auth.uid()::text = (storage.foldername(name))[1]);
```

**Policy 2: Allow public read access**
```sql
CREATE POLICY "Allow public downloads"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'avatars');
```

**Policy 3: Allow users to update their own files**
```sql
CREATE POLICY "Allow authenticated updates"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'avatars' AND auth.uid()::text = (storage.foldername(name))[1]);
```

## Step 7: Configure Email Settings (Optional)

For email verification:

1. Go to **Authentication** → **Settings**
2. Scroll to **Email Templates**
3. Customize confirmation email if needed
4. For development, you can disable email confirmation:
   - Go to **Authentication** → **Settings** → **Email Auth**
   - Toggle off "Enable email confirmations"

## Step 8: Test the App

1. Run `flutter pub get` to install dependencies
2. Run the app: `flutter run -d chrome`
3. Try signing up with a new account
4. Upload a profile picture
5. Check Supabase dashboard to see:
   - New user in **Authentication** → **Users**
   - Profile data in **Table Editor** → **profiles**
   - Uploaded image in **Storage** → **avatars**

## Troubleshooting

### "Invalid API key" error
- Double-check your URL and anon key in `supabase_config.dart`
- Make sure there are no extra spaces

### "Row Level Security policy violation"
- Make sure you ran all the SQL policies
- Check that RLS is enabled on the profiles table

### Image upload fails
- Verify the `avatars` bucket exists and is public
- Check storage policies are created correctly

### Email confirmation required
- Disable email confirmation in Auth settings for development
- Or check your email for confirmation link

## Database Schema

```
profiles
├── id (UUID, Primary Key, Foreign Key to auth.users)
├── email (TEXT, NOT NULL)
├── display_name (TEXT, nullable)
├── avatar_url (TEXT, nullable)
└── created_at (TIMESTAMP, default NOW())
```

## Storage Structure

```
avatars/
└── {user_id}/
    └── {filename}
```

Example: `avatars/123e4567-e89b-12d3-a456-426614174000/profile.jpg`

---

## Quick Reference

**Supabase Dashboard Sections:**
- **Authentication**: Manage users
- **Table Editor**: View/edit database tables
- **SQL Editor**: Run SQL queries
- **Storage**: Manage file uploads
- **API**: Get credentials

**Important URLs:**
- Dashboard: `https://app.supabase.com`
- Docs: `https://supabase.com/docs`
- Flutter Guide: `https://supabase.com/docs/guides/getting-started/tutorials/with-flutter`

---

Once setup is complete, your ClockWise app will have:
✅ User authentication (signup/login)
✅ Profile management
✅ Avatar image upload
✅ Secure data storage
✅ Real-time sync
