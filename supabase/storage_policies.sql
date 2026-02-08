-- =====================================================
-- Storage Bucket Policies for OnlineScanner
-- =====================================================
-- Apply these policies in Supabase Dashboard > Storage > Policies
-- after creating the buckets
-- =====================================================

-- =====================================================
-- BUCKET: user-documents
-- =====================================================

-- Allow users to upload their own documents
CREATE POLICY "Users can upload own documents"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'user-documents'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- Allow users to view their own documents
CREATE POLICY "Users can view own documents"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'user-documents'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- Allow users to update their own documents
CREATE POLICY "Users can update own documents"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'user-documents'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- Allow users to delete their own documents
CREATE POLICY "Users can delete own documents"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'user-documents'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- BUCKET: user-images
-- =====================================================

CREATE POLICY "Users can upload own images"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'user-images'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can view own images"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'user-images'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can update own images"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'user-images'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can delete own images"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'user-images'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- BUCKET: user-audio
-- =====================================================

CREATE POLICY "Users can upload own audio"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'user-audio'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can view own audio"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'user-audio'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can update own audio"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'user-audio'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can delete own audio"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'user-audio'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- BUCKET: user-video
-- =====================================================

CREATE POLICY "Users can upload own video"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'user-video'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can view own video"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'user-video'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can update own video"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'user-video'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can delete own video"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'user-video'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- BUCKET: scans
-- =====================================================

CREATE POLICY "Users can upload own scans"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'scans'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can view own scans"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'scans'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can update own scans"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'scans'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can delete own scans"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'scans'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- BUCKET: passport-photos
-- =====================================================

CREATE POLICY "Users can upload own passport photos"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = 'passport-photos'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can view own passport photos"
ON storage.objects FOR SELECT
USING (
    bucket_id = 'passport-photos'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can update own passport photos"
ON storage.objects FOR UPDATE
USING (
    bucket_id = 'passport-photos'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can delete own passport photos"
ON storage.objects FOR DELETE
USING (
    bucket_id = 'passport-photos'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- =====================================================
-- NOTES
-- =====================================================
-- 
-- These policies ensure that:
-- 1. Users can only upload to folders named with their user ID
-- 2. Users can only access files in their own folder
-- 3. File paths must follow pattern: bucket_name/user_id/filename
--
-- Example valid path: scans/550e8400-e29b-41d4-a716-446655440000/scan_123.pdf
-- Example invalid path: scans/scan_123.pdf (missing user_id folder)
--
-- =====================================================
