import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as path;
import 'supabase_client.dart';

class StorageService {
  final SupabaseClient _client;

  StorageService() : _client = SupabaseService().client;

  // ========== File Upload ==========

  /// Uploads a file to the specified bucket and path.
  /// Returns the public URL of the uploaded file.
  Future<String?> uploadFile(
    File file,
    String bucketName,
    String filePath,
  ) async {
    try {
      final fileExt = path.extension(file.path);
      final fileName = '${DateTime.now().millisecondsSinceEpoch}$fileExt';
      final fullPath = '$filePath/$fileName';

      await _client.storage
          .from(bucketName)
          .upload(
            fullPath,
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final publicUrl = _client.storage.from(bucketName).getPublicUrl(fullPath);
      return publicUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // ========== User Files Table Operations ==========

  /// Saves a file record to the user_files table
  /// Returns the file ID on success, null on failure
  Future<String?> saveUserFile({
    required String userId,
    required String fileName,
    required String fileType,
    required String storageBucket,
    required String publicUrl,
    int? fileSize,
    String? mimeType,
    String? storagePath,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _client
          .from('user_files')
          .insert({
            'user_id': userId,
            'file_name': fileName,
            'file_type': fileType,
            'file_size': fileSize,
            'mime_type': mimeType,
            'storage_path': storagePath,
            'storage_bucket': storageBucket,
            'public_url': publicUrl,
            'metadata': metadata ?? {},
            'created_at': DateTime.now().toIso8601String(),
          })
          .select('id')
          .single();

      return response['id'] as String?;
    } catch (e) {
      print('Error saving user file: $e');
      return null;
    }
  }

  /// Saves a scan record to the database with proper file reference
  Future<void> saveScanRecord({
    required String userId,
    required String fileId,
    required String imageUrl,
    required String scanType,
    Map<String, dynamic>? metadata,
    double? qualityScore,
    int? pageCount,
  }) async {
    try {
      await _client.from('scans').insert({
        'user_id': userId,
        'file_id': fileId,
        'image_url': imageUrl,
        'scan_type': scanType,
        'metadata': metadata ?? {},
        'quality_score': qualityScore,
        'page_count': pageCount,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('Error saving scan record: $e');
      throw e;
    }
  }

  // ========== File Retrieval ==========

  /// Get all files for a user
  Future<List<Map<String, dynamic>>> getUserFiles(String userId) async {
    try {
      final response = await _client
          .from('user_files')
          .select()
          .eq('user_id', userId)
          .isFilter('deleted_at', null)
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting user files: $e');
      return [];
    }
  }

  /// Get files by type
  Future<List<Map<String, dynamic>>> getUserFilesByType(
    String userId,
    String fileType,
  ) async {
    try {
      final response = await _client
          .from('user_files')
          .select()
          .eq('user_id', userId)
          .eq('file_type', fileType)
          .isFilter('deleted_at', null)
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting files by type: $e');
      return [];
    }
  }

  /// Search files by name or content
  Future<List<Map<String, dynamic>>> searchUserFiles(
    String userId,
    String query,
  ) async {
    try {
      final response = await _client
          .from('user_files')
          .select()
          .eq('user_id', userId)
          .or('file_name.ilike.%$query%,extracted_text.ilike.%$query%')
          .isFilter('deleted_at', null)
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error searching files: $e');
      return [];
    }
  }

  /// Get files with scans data joined
  Future<List<Map<String, dynamic>>> getUserScans(String userId) async {
    try {
      final response = await _client
          .from('user_files')
          .select('*, scans(*)')
          .eq('user_id', userId)
          .eq('file_type', 'scan')
          .isFilter('deleted_at', null)
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting user scans: $e');
      return [];
    }
  }

  // ========== File Management ==========

  /// Soft delete a file
  Future<bool> softDeleteFile(String fileId, String userId) async {
    try {
      await _client
          .from('user_files')
          .update({'deleted_at': DateTime.now().toIso8601String()})
          .eq('id', fileId)
          .eq('user_id', userId);

      return true;
    } catch (e) {
      print('Error deleting file: $e');
      return false;
    }
  }

  /// Toggle favorite status
  Future<bool> toggleFavorite(
    String fileId,
    String userId,
    bool isFavorite,
  ) async {
    try {
      await _client
          .from('user_files')
          .update({'is_favorite': isFavorite})
          .eq('id', fileId)
          .eq('user_id', userId);

      return true;
    } catch (e) {
      print('Error toggling favorite: $e');
      return false;
    }
  }

  /// Get user's total storage usage
  Future<int> getUserStorageUsage(String userId) async {
    try {
      final response = await _client.rpc(
        'get_user_storage_usage',
        params: {'p_user_id': userId},
      );

      return response as int? ?? 0;
    } catch (e) {
      print('Error getting storage usage: $e');
      return 0;
    }
  }

  // ========== Helper Methods ==========

  /// Determine file type from MIME type
  String getFileTypeFromMimeType(String? mimeType) {
    if (mimeType == null) return 'document';

    if (mimeType.startsWith('image/')) return 'image';
    if (mimeType.startsWith('video/')) return 'video';
    if (mimeType.startsWith('audio/')) return 'audio';
    if (mimeType == 'application/pdf') return 'pdf';
    if (mimeType.contains('word') ||
        mimeType.contains('document') ||
        mimeType.contains('text')) {
      return 'document';
    }

    return 'document';
  }

  /// Create bucket if not exists (optional helper, usually done in dashboard)
  Future<void> createBucketIfNotExists(String bucketName) async {
    try {
      await _client.storage.createBucket(bucketName);
    } catch (e) {
      // ignore if already exists
    }
  }
}
