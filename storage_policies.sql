-- ============================================
-- ClockWise Storage Policies Setup
-- Run this AFTER creating the "avatars" bucket
-- ============================================

-- IMPORTANT: First create the "avatars" bucket in Supabase Storage UI
-- Make sure it's set to PUBLIC

-- ============================================
-- 1. ALLOW AUTHENTICATED USERS TO UPLOAD
-- ============================================
CREATE POLICY "Allow authenticated users to upload avatars"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (
  bucket_id = 'avatars' 
  AND auth.uid()::text = (storage.foldername(name))[1]
);

-- ============================================
-- 2. ALLOW PUBLIC READ ACCESS
-- ============================================
CREATE POLICY "Allow public to view avatars"
ON storage.objects
FOR SELECT
TO public
USING (bucket_id = 'avatars');

-- ============================================
-- 3. ALLOW USERS TO UPDATE THEIR OWN FILES
-- ============================================
CREATE POLICY "Allow users to update their own avatars"
ON storage.objects
FOR UPDATE
TO authenticated
USING (
  bucket_id = 'avatars' 
  AND auth.uid()::text = (storage.foldername(name))[1]
);

-- ============================================
-- 4. ALLOW USERS TO DELETE THEIR OWN FILES
-- ============================================
CREATE POLICY "Allow users to delete their own avatars"
ON storage.objects
FOR DELETE
TO authenticated
USING (
  bucket_id = 'avatars' 
  AND auth.uid()::text = (storage.foldername(name))[1]
);

-- ============================================
-- STORAGE POLICIES COMPLETE!
-- ============================================
-- Your users can now:
-- ✅ Upload their own profile pictures
-- ✅ Update their own profile pictures
-- ✅ Delete their own profile pictures
-- ✅ Everyone can view profile pictures (public)
-- ============================================
