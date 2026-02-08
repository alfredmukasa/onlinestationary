# Database Setup Guide

## Quick Start

Follow these steps to set up the user files database schema and storage buckets.

### Prerequisites

- Supabase project created
- Supabase CLI installed (`npm install -g supabase`)
- Project linked to Supabase

### Step 1: Run Database Migration

```bash
# Navigate to project root
cd d:\AI\projects\OnlineScanner\onlinescanner

# Apply the migration
supabase db push
```

Or manually via Supabase Dashboard:
1. Go to SQL Editor
2. Copy contents from `supabase/migrations/003_user_files_schema.sql`
3. Execute the SQL

### Step 2: Create Storage Buckets

#### Option A: Via Dashboard (Recommended)

1. Go to **Storage** in Supabase Dashboard
2. Create the following buckets:

| Bucket Name | Public | File Size Limit | Allowed MIME Types |
|-------------|--------|-----------------|-------------------|
| `user-documents` | No | 50MB | PDF, DOC, DOCX, TXT, CSV |
| `user-images` | No | 10MB | JPEG, PNG, GIF, WebP |
| `user-audio` | No | 25MB | MP3, WAV, OGG, M4A |
| `user-video` | No | 100MB | MP4, WebM, MOV |
| `scans` | No | 20MB | JPEG, PNG, PDF |
| `passport-photos` | No | 5MB | JPEG, PNG |

3. For each bucket, add RLS policies in the **Policies** tab

#### Option B: Via Setup Script

```bash
# Navigate to supabase directory
cd supabase

# Install dependencies
npm install

# Set environment variables
export SUPABASE_URL="your-project-url"
export SUPABASE_SERVICE_KEY="your-service-role-key"

# Run setup script
npm run setup-buckets
```

### Step 3: Apply Storage Policies

For each bucket, apply these policies via SQL Editor:

```sql
-- Replace {BUCKET_NAME} with actual bucket name

-- Upload policy
CREATE POLICY "Users can upload own files"
ON storage.objects FOR INSERT
WITH CHECK (
    bucket_id = '{BUCKET_NAME}'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- View policy
CREATE POLICY "Users can view own files"
ON storage.objects FOR SELECT
USING (
    bucket_id = '{BUCKET_NAME}'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- Update policy
CREATE POLICY "Users can update own files"
ON storage.objects FOR UPDATE
USING (
    bucket_id = '{BUCKET_NAME}'
    AND auth.uid()::text = (storage.foldername(name))[1]
);

-- Delete policy
CREATE POLICY "Users can delete own files"
ON storage.objects FOR DELETE
USING (
    bucket_id = '{BUCKET_NAME}'
    AND auth.uid()::text = (storage.foldername(name))[1]
);
```

### Step 4: Verify Setup

Run these queries in SQL Editor to verify:

```sql
-- Check tables exist
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('user_files', 'folders', 'scans', 'shared_files', 'file_versions');

-- Check RLS is enabled
SELECT schemaname, tablename, rowsecurity 
FROM pg_tables 
WHERE schemaname = 'public' 
AND tablename IN ('user_files', 'folders', 'scans');

-- List storage buckets
SELECT * FROM storage.buckets;
```

### Step 5: Test Upload

Test from your Flutter app:

```dart
final file = File('test.pdf');
final storageService = StorageService();
final userId = supabase.auth.currentUser!.id;

// Upload to bucket
final url = await storageService.uploadFile(
  file, 
  'user-documents', 
  userId
);

// Save to database
await supabase.from('user_files').insert({
  'user_id': userId,
  'file_name': 'test.pdf',
  'file_type': 'pdf',
  'file_size': await file.length(),
  'storage_bucket': 'user-documents',
  'public_url': url,
});
```

## Troubleshooting

### Issue: "bucket not found"
**Solution**: Create the bucket in Storage section of Supabase Dashboard

### Issue: "permission denied" on upload
**Solution**: 
1. Check RLS policies are applied correctly
2. Ensure file path includes user_id: `bucket_name/user_id/filename`
3. Verify user is authenticated

### Issue: "file size too large"
**Solution**: Check bucket file size limits and adjust if needed

### Issue: Migration fails
**Solution**: 
1. Check if tables already exist
2. Drop existing tables if starting fresh
3. Ensure you have proper database permissions

## Advanced Configuration

### Custom File Size Limits

Modify in `setup_buckets.js`:

```javascript
{
  id: 'user-documents',
  fileSizeLimit: 104857600, // 100MB instead of 50MB
  // ...
}
```

### Additional MIME Types

Add to `allowedMimeTypes` array:

```javascript
allowedMimeTypes: [
  'application/pdf',
  'application/zip', // Add ZIP support
  // ...
]
```

### Automatic Cleanup

Set up a cron job to delete old soft-deleted files:

```sql
CREATE OR REPLACE FUNCTION cleanup_deleted_files()
RETURNS void AS $$
BEGIN
  DELETE FROM user_files
  WHERE deleted_at < NOW() - INTERVAL '30 days';
END;
$$ LANGUAGE plpgsql;

-- Schedule via pg_cron or external service
```

## Next Steps

1. ✅ Database schema created
2. ✅ Storage buckets configured
3. ✅ RLS policies applied
4. ⬜ Update `StorageService` to use new schema
5. ⬜ Implement file management UI
6. ⬜ Add search functionality
7. ⬜ Implement sharing features

## Reference

- [Schema Documentation](./USER_FILES_SCHEMA.md)
- [SQL Migration](./migrations/003_user_files_schema.sql)
- [Bucket Setup Script](./setup_buckets.js)
