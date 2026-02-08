/**
 * Supabase Storage Buckets Setup Script
 * Run this script to create all required storage buckets with their policies
 * 
 * Usage:
 * 1. Install Supabase CLI: npm install -g supabase
 * 2. Login: supabase login
 * 3. Link project: supabase link --project-ref YOUR_PROJECT_REF
 * 4. Run script: node setup_buckets.js
 */

import { createClient } from '@supabase/supabase-js';

// Get these from your .env file
const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_SERVICE_KEY = process.env.SUPABASE_SERVICE_KEY; // Service role key (admin)

const supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_KEY);

// Bucket configurations
const BUCKETS = [
  {
    id: 'user-documents',
    name: 'user-documents',
    public: false,
    fileSizeLimit: 52428800, // 50MB in bytes
    allowedMimeTypes: [
      'application/pdf',
      'application/msword',
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
      'application/vnd.ms-excel',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      'text/plain',
      'text/csv'
    ]
  },
  {
    id: 'user-images',
    name: 'user-images',
    public: false,
    fileSizeLimit: 10485760, // 10MB
    allowedMimeTypes: [
      'image/jpeg',
      'image/jpg',
      'image/png',
      'image/gif',
      'image/webp',
      'image/svg+xml'
    ]
  },
  {
    id: 'user-audio',
    name: 'user-audio',
    public: false,
    fileSizeLimit: 26214400, // 25MB
    allowedMimeTypes: [
      'audio/mpeg',
      'audio/mp3',
      'audio/wav',
      'audio/ogg',
      'audio/m4a',
      'audio/aac'
    ]
  },
  {
    id: 'user-video',
    name: 'user-video',
    public: false,
    fileSizeLimit: 104857600, // 100MB
    allowedMimeTypes: [
      'video/mp4',
      'video/webm',
      'video/quicktime',
      'video/x-msvideo',
      'video/mpeg'
    ]
  },
  {
    id: 'scans',
    name: 'scans',
    public: false,
    fileSizeLimit: 20971520, // 20MB
    allowedMimeTypes: [
      'image/jpeg',
      'image/jpg',
      'image/png',
      'application/pdf'
    ]
  },
  {
    id: 'passport-photos',
    name: 'passport-photos',
    public: false,
    fileSizeLimit: 5242880, // 5MB
    allowedMimeTypes: [
      'image/jpeg',
      'image/jpg',
      'image/png'
    ]
  }
];

// Storage policies for each bucket
const STORAGE_POLICIES = [
  {
    name: 'Users can upload own files',
    definition: `
      CREATE POLICY "Users can upload own files {BUCKET}"
      ON storage.objects FOR INSERT
      WITH CHECK (
        bucket_id = '{BUCKET}'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
    `
  },
  {
    name: 'Users can view own files',
    definition: `
      CREATE POLICY "Users can view own files {BUCKET}"
      ON storage.objects FOR SELECT
      USING (
        bucket_id = '{BUCKET}'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
    `
  },
  {
    name: 'Users can update own files',
    definition: `
      CREATE POLICY "Users can update own files {BUCKET}"
      ON storage.objects FOR UPDATE
      USING (
        bucket_id = '{BUCKET}'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
    `
  },
  {
    name: 'Users can delete own files',
    definition: `
      CREATE POLICY "Users can delete own files {BUCKET}"
      ON storage.objects FOR DELETE
      USING (
        bucket_id = '{BUCKET}'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
    `
  }
];

async function createBuckets() {
  console.log('🚀 Starting storage buckets setup...\n');

  for (const bucket of BUCKETS) {
    console.log(`📦 Creating bucket: ${bucket.name}`);
    
    try {
      // Create bucket
      const { data, error } = await supabase.storage.createBucket(bucket.id, {
        public: bucket.public,
        fileSizeLimit: bucket.fileSizeLimit,
        allowedMimeTypes: bucket.allowedMimeTypes
      });

      if (error) {
        if (error.message.includes('already exists')) {
          console.log(`   ℹ️  Bucket ${bucket.name} already exists`);
        } else {
          console.error(`   ❌ Error creating bucket ${bucket.name}:`, error.message);
        }
      } else {
        console.log(`   ✅ Bucket ${bucket.name} created successfully`);
      }

      // Apply storage policies
      console.log(`   🔒 Applying RLS policies for ${bucket.name}...`);
      
      for (const policy of STORAGE_POLICIES) {
        const policySQL = policy.definition.replace(/{BUCKET}/g, bucket.id);
        
        try {
          const { error: policyError } = await supabase.rpc('exec_sql', {
            sql: policySQL
          });

          if (policyError) {
            console.error(`   ⚠️  Policy error:`, policyError.message);
          } else {
            console.log(`   ✅ Applied: ${policy.name}`);
          }
        } catch (e) {
          console.log(`   ℹ️  Policy may already exist or SQL execution not available via RPC`);
        }
      }

      console.log('');
    } catch (err) {
      console.error(`   ❌ Unexpected error with ${bucket.name}:`, err);
    }
  }

  console.log('✨ Storage buckets setup complete!\n');
}

// Display bucket summary
function displaySummary() {
  console.log('📊 Bucket Configuration Summary:\n');
  console.log('┌─────────────────────┬──────────┬────────────┬────────────────┐');
  console.log('│ Bucket              │ Public   │ Max Size   │ MIME Types     │');
  console.log('├─────────────────────┼──────────┼────────────┼────────────────┤');
  
  BUCKETS.forEach(bucket => {
    const sizeMB = (bucket.fileSizeLimit / 1048576).toFixed(0);
    const mimeCount = bucket.allowedMimeTypes.length;
    console.log(
      `│ ${bucket.name.padEnd(19)} │ ${bucket.public ? 'Yes' : 'No '} │ ${sizeMB.padStart(6)}MB │ ${mimeCount} types       │`
    );
  });
  
  console.log('└─────────────────────┴──────────┴────────────┴────────────────┘\n');
}

// Main execution
async function main() {
  console.log('\n========================================');
  console.log('  Supabase Storage Buckets Setup');
  console.log('========================================\n');

  if (!SUPABASE_URL || !SUPABASE_SERVICE_KEY) {
    console.error('❌ Error: SUPABASE_URL and SUPABASE_SERVICE_KEY must be set in environment variables');
    process.exit(1);
  }

  displaySummary();
  await createBuckets();

  console.log('📝 Next Steps:');
  console.log('1. Run the SQL migration: supabase db push');
  console.log('2. Verify buckets in Supabase Dashboard > Storage');
  console.log('3. Test file uploads from your app\n');
}

// Run the setup
main().catch(console.error);
