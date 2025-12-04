# ClockWise Features Guide

## ✅ What's Working Now

### 1. **User Authentication** 
- ✅ Sign up with email/password
- ✅ Login with credentials
- ✅ Logout functionality
- ✅ Session persistence
- ✅ Protected routes

**How it works:**
- Uses Supabase Auth
- JWT tokens for security
- Auto-redirects based on auth state
- Splash screen checks if user is logged in

### 2. **Profile Picture Upload** 🖼️
- ✅ Click camera icon to upload
- ✅ Supports all image formats (jpg, png, gif, etc.)
- ✅ Uploads to Supabase Storage
- ✅ Stores in user-specific folder
- ✅ Public URL generated automatically
- ✅ Updates profile in real-time

**How it works:**
- Uses `file_picker` package for web
- Uploads to `avatars/{user_id}/{filename}`
- Stores URL in `profiles` table
- Displays with `Image.network()`

### 3. **Profile Management**
- ✅ View profile information
- ✅ Edit display name
- ✅ See member since date
- ✅ View email address

**How it works:**
- Data stored in Supabase `profiles` table
- Real-time updates with Provider
- Row Level Security ensures privacy

### 4. **Task Management**
- ✅ Add tasks
- ✅ Mark complete/incomplete
- ✅ Delete tasks
- ✅ Swipe gestures
- ✅ Real-time UI updates

**Current limitation:** Tasks are stored in memory only (not in database yet)

### 5. **Pomodoro Timer**
- ✅ 25/5/15 minute sessions
- ✅ Start/Pause/Reset
- ✅ Auto-switch sessions
- ✅ Session counter
- ✅ Circular progress indicator

**Current limitation:** Timer state not persisted to database

### 6. **Calendar**
- ✅ Monthly view
- ✅ Add events
- ✅ Navigate months
- ✅ Visual indicators

**Current limitation:** Events stored in memory only

### 7. **Notifications**
- ✅ Active/Trash tabs
- ✅ Mark as read
- ✅ Delete/Restore
- ✅ Unread counter

**Current limitation:** Notifications stored in memory only

### 8. **Analytics**
- ✅ Task completion stats
- ✅ Pomodoro session stats
- ✅ Pie chart
- ✅ Bar chart

**Current limitation:** Analytics based on session data only

---

## 🎨 Image Upload Feature Details

### Where It's Used:
**Profile Picture Upload** - Main implementation

### How to Use:
1. Login to your account
2. Navigate to Profile tab (bottom right)
3. Click the camera icon on your profile picture
4. Select an image from your computer
5. Wait for upload (shows loading spinner)
6. Image appears immediately after upload

### Technical Details:
- **Package**: `file_picker` for web file selection
- **Storage**: Supabase Storage bucket named `avatars`
- **Path**: `avatars/{user_id}/{filename}`
- **Access**: Public read, authenticated write
- **Format**: Supports all image formats
- **Size**: No limit set (can be configured in Supabase)

### Code Flow:
```
User clicks camera icon
  ↓
FilePicker.platform.pickFiles()
  ↓
Get file bytes
  ↓
Upload to Supabase Storage
  ↓
Get public URL
  ↓
Update profiles table with URL
  ↓
Provider notifies listeners
  ↓
UI updates with new image
```

---

## 🔄 Data Flow

### With Supabase (Profile Data):
```
User Action → Provider → Supabase API → Database/Storage
                ↓
         notifyListeners()
                ↓
           UI Updates
```

### Without Supabase (Tasks, Timer, etc.):
```
User Action → Provider → In-Memory State
                ↓
         notifyListeners()
                ↓
           UI Updates
```

---

## 🚀 Future Enhancements (Optional)

### To Make Full Use of Supabase:

1. **Persist Tasks to Database**
   - Create `tasks` table
   - Sync with Supabase
   - Access tasks from any device

2. **Persist Calendar Events**
   - Create `events` table
   - Real-time sync

3. **Persist Pomodoro History**
   - Create `pomodoro_sessions` table
   - Track all completed sessions
   - Better analytics

4. **Task Attachments**
   - Add image upload to tasks
   - Store in Supabase Storage
   - Visual task management

5. **Productivity Journal**
   - New feature with image uploads
   - Daily entries with photos
   - Mood tracking

---

## 📊 Current Database Structure

### Tables:
- ✅ `profiles` - User profile data

### Storage Buckets:
- ✅ `avatars` - Profile pictures

### Authentication:
- ✅ Email/Password auth enabled
- ✅ JWT tokens
- ✅ Session management

---

## 🎯 What Makes This Special

1. **Real Image Upload**: Not just a demo - actually uploads to cloud storage
2. **Secure**: Row Level Security ensures users only see their own data
3. **Production-Ready**: Uses industry-standard Supabase backend
4. **Scalable**: Can easily add more features
5. **Modern**: AJAX-style updates, smooth animations
6. **Professional**: Clean code, organized structure

---

## 🛠️ Setup Required

Before the app works, you MUST:
1. Create Supabase project
2. Setup database table
3. Create storage bucket
4. Configure policies
5. Update config file with credentials

See `SUPABASE_SETUP.md` for detailed instructions.

---

## 💡 Tips

- **First Time**: Follow SUPABASE_SETUP.md carefully
- **Testing**: Create a test account to try features
- **Images**: Use small images for faster uploads
- **Browser**: Works best in Chrome
- **Development**: Use Supabase dashboard to view data

---

## 🐛 Troubleshooting

**Can't login?**
- Check Supabase credentials in config file
- Verify database table exists
- Check browser console for errors

**Image upload fails?**
- Verify storage bucket exists
- Check storage policies
- Ensure bucket is public

**Profile not loading?**
- Check profiles table has data
- Verify RLS policies are correct
- Check network tab in browser dev tools

---

Built with ❤️ using Flutter + Supabase
