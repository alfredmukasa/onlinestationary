# User Files Database Schema

This document describes the database schema and storage configuration for the OnlineScanner application.

## Overview

The schema supports multiple file types:
- **PDFs** - PDF documents
- **Documents** - Word docs, text files
- **Audio** - MP3, WAV, M4A files
- **Video** - MP4, WebM files
- **Images** - JPEG, PNG, GIF, WebP
- **Scans** - Document scans, receipts, passport photos
- **URLs** - Bookmarked web links

## Database Tables

### 1. `user_files` (Main Table)
Universal table for all file types with support for:
- File metadata (name, type, size, mime type)
- Storage information (bucket, path, URL)
- URL-specific fields (for bookmarks)
- OCR/text extraction results
- Organization (folders, tags, favorites)
- Processing status
- Soft delete support

### 2. `folders`
Hierarchical folder structure for organizing files:
- Nested folder support (parent_folder_id)
- Custom colors and icons
- Full path tracking

### 3. `scans`
Specialized table for document scans:
- Scan type classification
- Quality scores
- Edge detection status
- Page count for multi-page scans
- Applied filters

### 4. `shared_files`
File sharing functionality:
- Share via link, email, or user
- Access levels (view, edit, download)
- Password protection
- Expiration dates
- Download limits

### 5. `file_versions`
Version control for files:
- Version history
- Change descriptions
- Storage paths for each version

## Storage Buckets

### Configuration

| Bucket | Purpose | Size Limit | Public |
|--------|---------|------------|--------|
| `user-documents` | PDFs, Word docs | 50MB | No |
| `user-images` | Images | 10MB | No |
| `user-audio` | Audio files | 25MB | No |
| `user-video` | Video files | 100MB | No |
| `scans` | Scanned documents | 20MB | No |
| `passport-photos` | Passport photos | 5MB | No |

### Storage Policies

All buckets follow the same RLS pattern:
- Users can only upload to their own folder (identified by user_id)
- Users can only view/update/delete their own files
- Folder structure: `bucket_name/user_id/filename`

Example path: `scans/550e8400-e29b-41d4-a716-446655440000/scan_1234567890.pdf`

## Row Level Security (RLS)

All tables have RLS enabled with policies ensuring:
- Users can only access their own files
- Users can access files shared with them
- Users can only share files they own
- All operations are user-scoped

## Key Features

### 1. Soft Delete
Files are marked with `deleted_at` timestamp instead of being permanently deleted, allowing for:
- Trash/recycle bin functionality
- Recovery of accidentally deleted files
- Permanent deletion after retention period

### 2. Full-Text Search
Extracted text from OCR and documents stored in `extracted_text` column enables:
- Search across all file content
- Confidence scoring for OCR results

### 3. File Versioning
Track changes to files with:
- Version numbers
- Change descriptions
- Access to previous versions

### 4. Sharing Controls
Flexible sharing with:
- Link-based sharing with tokens
- User-to-user sharing
- Email invitations
- Expiration dates
- Download limits
- Password protection

### 5. Organization
Multiple ways to organize files:
- Nested folders
- Tags (array support)
- Favorites
- Archive

## Usage Examples

### Upload a File
```dart
final storageService = StorageService();
final url = await storageService.uploadFile(file, 'user-documents', userId);

await supabase.from('user_files').insert({
  'user_id': userId,
  'file_name': 'document.pdf',
  'file_type': 'pdf',
  'file_size': fileSize,
  'storage_bucket': 'user-documents',
  'public_url': url,
});
```

### Search Files
```sql
SELECT * FROM user_files
WHERE user_id = auth.uid()
AND (
  file_name ILIKE '%search%'
  OR extracted_text ILIKE '%search%'
)
AND deleted_at IS NULL;
```

### Share a File
```sql
INSERT INTO shared_files (file_id, shared_by_user_id, share_type, access_level, expires_at)
VALUES ('file-uuid', auth.uid(), 'link', 'view', NOW() + INTERVAL '7 days');
```

### Get Storage Usage
```sql
SELECT get_user_storage_usage(auth.uid());
```

## Migration Instructions

1. Copy the SQL file to your Supabase project
2. Run the migration: `supabase migration up`
3. Create storage buckets via Dashboard or API
4. Apply storage policies for each bucket
5. Test with sample uploads

## Important Notes

- **User ID Scoping**: All file paths must include user_id as first folder
- **MIME Type Validation**: Enforce on client side before upload
- **File Size Limits**: Configured per bucket, enforce before upload
- **Rate Limiting**: Consider implementing rate limits for uploads
- **Cleanup Jobs**: Set up cron jobs to permanently delete old soft-deleted files
