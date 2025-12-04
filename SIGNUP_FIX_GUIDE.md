# 🔧 Signup Issue Fix

## Error Message:
```
Sign up failed: PostgrestException(message: new row violates row-level security policy for table "profiles", code: 42501, details: , hint: null)
```

## What's Wrong?
The trigger function doesn't have permission to insert into the `profiles` table because of Row Level Security (RLS).

---

## ✅ Quick Fix (2 minutes)

### Step 1: Go to Supabase SQL Editor

1. Open your Supabase dashboard
2. Click **SQL Editor** (left sidebar)
3. Click **"New query"**

### Step 2: Run This SQL

Copy and paste this entire code:

```sql
-- Drop the old trigger and function
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP FUNCTION IF EXISTS public.handle_new_user();

-- Create new function with SECURITY DEFINER
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
SECURITY DEFINER
SET search_path = public
LANGUAGE plpgsql
AS $$
BEGIN
  INSERT INTO public.profiles (id, email, created_at)
  VALUES (NEW.id, NEW.email, NOW());
  RETURN NEW;
END;
$$;

-- Recreate the trigger
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();
```

### Step 3: Click "Run"

You should see: **"Success. No rows returned"**

---

## ✅ Test It

1. Go back to your app
2. Try to sign up again
3. Should work now! ✅

---

## What Changed?

**Before:**
```sql
CREATE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
-- Function runs with user's permissions (blocked by RLS)
```

**After:**
```sql
CREATE FUNCTION public.handle_new_user()
RETURNS TRIGGER
SECURITY DEFINER  ← This is the fix!
SET search_path = public
-- Function runs with elevated permissions (bypasses RLS)
```

**`SECURITY DEFINER`** makes the function run with the permissions of the user who created it (the database owner), not the user who triggered it. This allows it to bypass RLS policies.

---

## Alternative: Use the Fix File

I created a file called `fix_signup_issue.sql` - just copy all its content and run it in Supabase SQL Editor.

---

## Why This Happened?

When a user signs up:
1. Supabase creates user in `auth.users` table
2. Trigger fires to create profile
3. But the user isn't "logged in" yet during signup
4. RLS policy blocks the insert
5. Signup fails ❌

With `SECURITY DEFINER`:
1. Supabase creates user in `auth.users` table
2. Trigger fires with elevated permissions
3. Profile is created successfully
4. Signup works! ✅

---

**Status:** Run the SQL above and signup will work immediately!
