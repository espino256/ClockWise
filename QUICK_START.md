# 🚀 ClockWise - Quick Start Guide

## What You Have

A complete Flutter web app with:
- ✅ User authentication (login/signup)
- ✅ **Profile picture upload** (image upload feature)
- ✅ Task management
- ✅ Pomodoro timer
- ✅ Calendar
- ✅ Notifications
- ✅ Analytics

---

## ⚡ 5-Minute Setup

### 1. Create Supabase Project (2 min)
```
1. Go to https://supabase.com
2. Sign up (free)
3. Click "New Project"
4. Name: ClockWise
5. Set password
6. Wait for project creation
```

### 2. Setup Database (1 min)
```
1. Go to SQL Editor in Supabase
2. Paste this SQL:

CREATE TABLE profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  email TEXT NOT NULL,
  display_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile"
  ON profiles FOR INSERT WITH CHECK (auth.uid() = id);

3. Click "Run"
```

### 3. Create Storage Bucket (1 min)
```
1. Go to Storage in Supabase
2. Click "Create bucket"
3. Name: avatars
4. Make it PUBLIC
5. Click "Create"
```

### 4. Update Config (1 min)
```
1. In Supabase, go to Settings → API
2. Copy "Project URL" and "anon public" key
3. Open: lib/config/supabase_config.dart
4. Replace YOUR_SUPABASE_URL and YOUR_SUPABASE_ANON_KEY
```

### 5. Run App
```bash
flutter pub get
flutter run -d chrome
```

---

## 🎯 Test Image Upload

1. **Sign Up**
   - Enter email, password, name
   - Click "Sign Up"

2. **Login**
   - Enter credentials
   - Click "Login"

3. **Upload Avatar**
   - Go to Profile tab (bottom right)
   - Click camera icon on profile picture
   - Select an image
   - Wait for upload
   - See it appear!

---

## 📁 Key Files

### Must Configure:
- `lib/config/supabase_config.dart` ← Add your credentials here

### Image Upload Code:
- `lib/pages/profile_page.dart` ← Profile picture upload
- `lib/providers/auth_provider.dart` ← Upload logic

### Documentation:
- `SUPABASE_SETUP.md` ← Detailed setup guide
- `FEATURES_GUIDE.md` ← Feature explanations
- `PROJECT_SUMMARY.md` ← Complete overview

---

## 🖼️ Image Upload Feature

**Where:** Profile page → Camera icon

**What it does:**
- Opens file picker
- Uploads to Supabase Storage
- Stores in `avatars/{user_id}/filename`
- Updates database with URL
- Displays image immediately

**Supported formats:** JPG, PNG, GIF, WEBP, etc.

---

## 🐛 Troubleshooting

**"Invalid API key"**
→ Check `lib/config/supabase_config.dart`

**"Table doesn't exist"**
→ Run the SQL in Supabase SQL Editor

**"Storage bucket not found"**
→ Create `avatars` bucket in Supabase Storage

**Image upload fails**
→ Make sure `avatars` bucket is PUBLIC

---

## 📊 What's Stored Where

### Supabase Database:
- User accounts (auth.users)
- Profile data (profiles table)
- Avatar URLs (profiles.avatar_url)

### Supabase Storage:
- Profile pictures (avatars bucket)

### In-Memory (not persisted):
- Tasks
- Calendar events
- Notifications
- Timer state

---

## 🎨 App Structure

```
6 Pages:
├── Login/Signup (authentication)
├── Home (dashboard with tasks)
├── Focus Timer (Pomodoro)
├── Calendar (monthly view)
├── Notifications (alerts)
└── Profile (with image upload) ← IMAGE UPLOAD HERE
```

---

## ✨ Key Features

1. **Authentication**: Full signup/login system
2. **Image Upload**: Profile picture to cloud storage
3. **Tasks**: Add, complete, delete
4. **Timer**: 25/5/15 min Pomodoro
5. **Calendar**: Monthly events
6. **Notifications**: With trash
7. **Analytics**: Charts and stats

---

## 🔐 Security

- Row Level Security (RLS) enabled
- Users can only access their own data
- Secure file uploads
- JWT authentication
- HTTPS encryption

---

## 📝 Next Steps

1. ✅ Setup Supabase (follow steps above)
2. ✅ Run the app
3. ✅ Create account
4. ✅ Upload profile picture
5. ✅ Test all features
6. 🎯 Optional: Extend to add more image upload features

---

## 💡 Tips

- Use small images for faster uploads
- Check Supabase dashboard to see uploaded files
- View database tables in Table Editor
- Check Storage to see uploaded images
- Use Chrome for best compatibility

---

## 🎓 What You Can Learn

- Flutter web development
- Supabase integration
- File upload to cloud
- User authentication
- State management
- Modern UI design

---

## 📞 Need Help?

1. Check `SUPABASE_SETUP.md` for detailed setup
2. Read `FEATURES_GUIDE.md` for feature details
3. See `PROJECT_SUMMARY.md` for overview
4. Check browser console for errors
5. View Supabase logs in dashboard

---

**Time to Complete Setup:** ~5 minutes
**Difficulty:** Easy
**Result:** Fully functional app with image upload!

---

🎉 **You're Ready!** Follow the 5-minute setup above and start using ClockWise!
