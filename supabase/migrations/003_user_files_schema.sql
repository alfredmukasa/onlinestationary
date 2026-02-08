-- =====================================================
-- OnlineScanner - User Files Database Schema
-- =====================================================
-- This schema defines tables for all user file types and storage policies
-- Categories: PDFs, Documents, Audio, Videos, URL Links, Images, Scans
-- =====================================================

-- =====================================================
-- ENABLE REQUIRED EXTENSIONS
-- =====================================================
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- FOLDERS TABLE (For organizing files)
-- Created FIRST because user_files references it
-- =====================================================
CREATE TABLE IF NOT EXISTS folders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Folder Information
    name TEXT NOT NULL,
    description TEXT,
    color TEXT, -- Hex color for UI
    icon TEXT, -- Icon name/emoji
    
    -- Hierarchy (for nested folders)
    parent_folder_id UUID REFERENCES folders(id) ON DELETE CASCADE,
    path TEXT, -- Full path for quick lookups
    
    -- Metadata
    metadata JSONB DEFAULT '{}',
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Unique constraint: user can't have duplicate folder names at same level
    UNIQUE(user_id, name, parent_folder_id)
);

-- =====================================================
-- MAIN FILES TABLE (Universal for all file types)
-- =====================================================
CREATE TABLE IF NOT EXISTS user_files (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- File Metadata
    file_name TEXT NOT NULL,
    file_type TEXT NOT NULL CHECK (file_type IN (
        'pdf', 'document', 'audio', 'video', 'image', 'scan', 'url'
    )),
    file_size BIGINT, -- Size in bytes (NULL for URLs)
    mime_type TEXT,
    
    -- Storage Information
    storage_path TEXT, -- Path in Supabase Storage (NULL for URLs)
    storage_bucket TEXT, -- Bucket name
    public_url TEXT, -- Public URL for the file
    
    -- URL-specific fields
    original_url TEXT, -- For URL links
    url_title TEXT, -- Title of the linked page
    url_description TEXT, -- Description/summary
    url_favicon TEXT, -- Favicon URL
    
    -- File Processing Status
    is_processed BOOLEAN DEFAULT FALSE,
    processing_status TEXT, -- 'pending', 'processing', 'completed', 'failed'
    
    -- OCR and Text Extraction
    has_text BOOLEAN DEFAULT FALSE,
    extracted_text TEXT,
    ocr_confidence NUMERIC(5,2), -- 0-100
    
    -- Organization
    folder_id UUID REFERENCES folders(id) ON DELETE SET NULL,
    tags TEXT[], -- Array of tags
    is_favorite BOOLEAN DEFAULT FALSE,
    is_archived BOOLEAN DEFAULT FALSE,
    
    -- Additional Metadata (JSON for flexibility)
    metadata JSONB DEFAULT '{}',
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_accessed_at TIMESTAMP WITH TIME ZONE,
    
    -- Soft Delete
    deleted_at TIMESTAMP WITH TIME ZONE
);

-- =====================================================
-- SCANS TABLE (Specialized for document scans)
-- =====================================================
CREATE TABLE IF NOT EXISTS scans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    file_id UUID REFERENCES user_files(id) ON DELETE CASCADE,
    
    -- Scan Type
    scan_type TEXT CHECK (scan_type IN (
        'document', 'passport_photo', 'receipt', 'business_card', 'id_card', 'invoice'
    )),
    
    -- Scan Quality
    quality_score NUMERIC(5,2), -- 0-100
    has_edges_detected BOOLEAN DEFAULT FALSE,
    page_count INTEGER DEFAULT 1,
    
    -- Processing Details
    filters_applied TEXT[], -- e.g., ['grayscale', 'enhance', 'deskew']
    image_url TEXT NOT NULL,
    
    -- Scan-specific Metadata
    metadata JSONB DEFAULT '{}',
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- SHARED FILES TABLE (For file sharing)
-- =====================================================
CREATE TABLE IF NOT EXISTS shared_files (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    file_id UUID NOT NULL REFERENCES user_files(id) ON DELETE CASCADE,
    shared_by_user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Sharing Method
    share_type TEXT CHECK (share_type IN ('link', 'email', 'user')),
    shared_with_user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE, -- For user-to-user sharing
    shared_with_email TEXT, -- For email sharing
    
    -- Access Control
    access_level TEXT DEFAULT 'view' CHECK (access_level IN ('view', 'edit', 'download')),
    password_hash TEXT, -- Optional password protection
    
    -- Link Settings
    share_token UUID DEFAULT uuid_generate_v4(), -- Unique token for sharing links
    expires_at TIMESTAMP WITH TIME ZONE,
    max_downloads INTEGER,
    download_count INTEGER DEFAULT 0,
    
    -- Status
    is_active BOOLEAN DEFAULT TRUE,
    revoked_at TIMESTAMP WITH TIME ZONE,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_accessed_at TIMESTAMP WITH TIME ZONE
);

-- =====================================================
-- FILE VERSIONS TABLE (For version control)
-- =====================================================
CREATE TABLE IF NOT EXISTS file_versions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    file_id UUID NOT NULL REFERENCES user_files(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Version Information
    version_number INTEGER NOT NULL,
    storage_path TEXT NOT NULL,
    file_size BIGINT,
    
    -- Change Information
    change_description TEXT,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- INDEXES FOR PERFORMANCE
-- =====================================================

-- Folders Indexes (created first)
CREATE INDEX IF NOT EXISTS idx_folders_user_id ON folders(user_id);
CREATE INDEX IF NOT EXISTS idx_folders_parent_id ON folders(parent_folder_id);

-- User Files Indexes
CREATE INDEX IF NOT EXISTS idx_user_files_user_id ON user_files(user_id);
CREATE INDEX IF NOT EXISTS idx_user_files_file_type ON user_files(file_type);
CREATE INDEX IF NOT EXISTS idx_user_files_created_at ON user_files(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_user_files_folder_id ON user_files(folder_id);
CREATE INDEX IF NOT EXISTS idx_user_files_tags ON user_files USING GIN(tags);
CREATE INDEX IF NOT EXISTS idx_user_files_is_favorite ON user_files(user_id, is_favorite) WHERE is_favorite = TRUE;
CREATE INDEX IF NOT EXISTS idx_user_files_deleted ON user_files(deleted_at) WHERE deleted_at IS NULL;

-- Scans Indexes
CREATE INDEX IF NOT EXISTS idx_scans_user_id ON scans(user_id);
CREATE INDEX IF NOT EXISTS idx_scans_file_id ON scans(file_id);
CREATE INDEX IF NOT EXISTS idx_scans_scan_type ON scans(scan_type);

-- Shared Files Indexes
CREATE INDEX IF NOT EXISTS idx_shared_files_file_id ON shared_files(file_id);
CREATE INDEX IF NOT EXISTS idx_shared_files_token ON shared_files(share_token);
CREATE INDEX IF NOT EXISTS idx_shared_files_shared_by ON shared_files(shared_by_user_id);

-- =====================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- =====================================================

-- Enable RLS on all tables
ALTER TABLE folders ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_files ENABLE ROW LEVEL SECURITY;
ALTER TABLE scans ENABLE ROW LEVEL SECURITY;
ALTER TABLE shared_files ENABLE ROW LEVEL SECURITY;
ALTER TABLE file_versions ENABLE ROW LEVEL SECURITY;

-- =====================================================
-- FOLDERS POLICIES
-- =====================================================

CREATE POLICY "Users can view own folders"
    ON folders FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own folders"
    ON folders FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own folders"
    ON folders FOR UPDATE
    USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own folders"
    ON folders FOR DELETE
    USING (auth.uid() = user_id);

-- =====================================================
-- USER FILES POLICIES
-- =====================================================

-- Users can view their own files and files shared with them
CREATE POLICY "Users can view own files"
    ON user_files FOR SELECT
    USING (
        auth.uid() = user_id
        OR id IN (
            SELECT file_id FROM shared_files
            WHERE shared_with_user_id = auth.uid()
            AND is_active = TRUE
            AND (expires_at IS NULL OR expires_at > NOW())
        )
    );

-- Users can insert their own files
CREATE POLICY "Users can insert own files"
    ON user_files FOR INSERT
    WITH CHECK (auth.uid() = user_id);

-- Users can update their own files
CREATE POLICY "Users can update own files"
    ON user_files FOR UPDATE
    USING (auth.uid() = user_id);

-- Users can delete their own files
CREATE POLICY "Users can delete own files"
    ON user_files FOR DELETE
    USING (auth.uid() = user_id);

-- =====================================================
-- SCANS POLICIES
-- =====================================================

CREATE POLICY "Users can view own scans"
    ON scans FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own scans"
    ON scans FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own scans"
    ON scans FOR UPDATE
    USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own scans"
    ON scans FOR DELETE
    USING (auth.uid() = user_id);

-- =====================================================
-- SHARED FILES POLICIES
-- =====================================================

CREATE POLICY "Users can view shares they created or received"
    ON shared_files FOR SELECT
    USING (
        auth.uid() = shared_by_user_id
        OR auth.uid() = shared_with_user_id
    );

CREATE POLICY "Users can create shares for their files"
    ON shared_files FOR INSERT
    WITH CHECK (
        auth.uid() = shared_by_user_id
        AND EXISTS (
            SELECT 1 FROM user_files
            WHERE id = file_id AND user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update their shares"
    ON shared_files FOR UPDATE
    USING (auth.uid() = shared_by_user_id);

CREATE POLICY "Users can delete their shares"
    ON shared_files FOR DELETE
    USING (auth.uid() = shared_by_user_id);

-- =====================================================
-- FILE VERSIONS POLICIES
-- =====================================================

CREATE POLICY "Users can view versions of their files"
    ON file_versions FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can create versions"
    ON file_versions FOR INSERT
    WITH CHECK (auth.uid() = user_id);

-- =====================================================
-- TRIGGERS FOR AUTO-UPDATE
-- =====================================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply trigger to folders
CREATE TRIGGER update_folders_updated_at
    BEFORE UPDATE ON folders
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Apply trigger to user_files
CREATE TRIGGER update_user_files_updated_at
    BEFORE UPDATE ON user_files
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- HELPER FUNCTIONS
-- =====================================================

-- Function to get user's total storage usage
CREATE OR REPLACE FUNCTION get_user_storage_usage(p_user_id UUID)
RETURNS BIGINT AS $$
    SELECT COALESCE(SUM(file_size), 0)
    FROM user_files
    WHERE user_id = p_user_id
    AND deleted_at IS NULL;
$$ LANGUAGE SQL STABLE;

-- Function to soft delete files
CREATE OR REPLACE FUNCTION soft_delete_file(p_file_id UUID)
RETURNS VOID AS $$
    UPDATE user_files
    SET deleted_at = NOW()
    WHERE id = p_file_id
    AND user_id = auth.uid();
$$ LANGUAGE SQL;

-- =====================================================
-- EXAMPLE QUERIES (Commented)
-- =====================================================

/*
-- Get all files for a user
SELECT * FROM user_files
WHERE user_id = auth.uid()
AND deleted_at IS NULL
ORDER BY created_at DESC;

-- Get files by type
SELECT * FROM user_files
WHERE user_id = auth.uid()
AND file_type = 'pdf'
AND deleted_at IS NULL;

-- Get favorite files
SELECT * FROM user_files
WHERE user_id = auth.uid()
AND is_favorite = TRUE
AND deleted_at IS NULL;

-- Get files in a folder
SELECT * FROM user_files
WHERE folder_id = 'some-folder-uuid'
AND deleted_at IS NULL;

-- Search files by tags
SELECT * FROM user_files
WHERE user_id = auth.uid()
AND tags && ARRAY['work', 'important']
AND deleted_at IS NULL;

-- Get shared files
SELECT f.*, s.access_level, s.expires_at
FROM user_files f
JOIN shared_files s ON f.id = s.file_id
WHERE s.shared_with_user_id = auth.uid()
AND s.is_active = TRUE
AND (s.expires_at IS NULL OR s.expires_at > NOW());
*/
