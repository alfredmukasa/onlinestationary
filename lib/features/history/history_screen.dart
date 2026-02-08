import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/storage_service.dart';
import '../../core/providers/auth_provider.dart';

// Provider for user files
final userFilesProvider =
    StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) async* {
      final user = ref.watch(authStateProvider).value;
      if (user?.id == null) {
        yield [];
        return;
      }

      final storageService = StorageService();

      // Poll every 5 seconds for new files
      while (true) {
        try {
          final files = await storageService.getUserFiles(user!.id);
          yield files;
        } catch (e) {
          print('Error fetching files: $e');
          yield [];
        }
        await Future.delayed(const Duration(seconds: 5));
      }
    });

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  int _selectedFilterIndex = 0;
  final List<Map<String, String>> _filters = [
    {'label': 'All', 'type': ''},
    {'label': 'Images', 'type': 'image'},
    {'label': 'PDFs', 'type': 'pdf'},
    {'label': 'Docs', 'type': 'document'},
    {'label': 'Scans', 'type': 'scan'},
  ];

  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Group files by time period
  Map<String, List<Map<String, dynamic>>> _groupFilesByPeriod(
    List<Map<String, dynamic>> files,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final lastWeek = today.subtract(const Duration(days: 7));

    final Map<String, List<Map<String, dynamic>>> grouped = {
      'Today': [],
      'Yesterday': [],
      'Last Week': [],
      'Older': [],
    };

    for (final file in files) {
      final createdAt = DateTime.parse(file['created_at'] as String);
      final fileDate = DateTime(createdAt.year, createdAt.month, createdAt.day);

      if (fileDate.isAtSameMomentAs(today)) {
        grouped['Today']!.add(file);
      } else if (fileDate.isAtSameMomentAs(yesterday)) {
        grouped['Yesterday']!.add(file);
      } else if (fileDate.isAfter(lastWeek)) {
        grouped['Last Week']!.add(file);
      } else {
        grouped['Older']!.add(file);
      }
    }

    // Remove empty groups
    grouped.removeWhere((key, value) => value.isEmpty);
    return grouped;
  }

  // Format file size
  String _formatFileSize(int? bytes) {
    if (bytes == null) return 'Unknown';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  // Get icon and color for file type
  Map<String, dynamic> _getFileIconAndColor(String fileType) {
    switch (fileType) {
      case 'image':
        return {'icon': Icons.image, 'color': Colors.purple};
      case 'pdf':
        return {'icon': Icons.picture_as_pdf, 'color': Colors.red};
      case 'document':
        return {'icon': Icons.description, 'color': Colors.blue.shade700};
      case 'scan':
        return {'icon': Icons.scanner, 'color': Colors.green};
      case 'video':
        return {'icon': Icons.video_library, 'color': Colors.orange};
      case 'audio':
        return {'icon': Icons.audio_file, 'color': Colors.teal};
      case 'url':
        return {'icon': Icons.link, 'color': Colors.cyan};
      default:
        return {'icon': Icons.insert_drive_file, 'color': Colors.grey};
    }
  }

  @override
  Widget build(BuildContext context) {
    final filesAsync = ref.watch(userFilesProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // iOS Style Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.history,
                        color: AppTheme.forestGreen,
                        size: 28,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'History',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.secondaryDark,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => ref.invalidate(userFilesProvider),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.sync,
                        color: AppTheme.forestGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: const InputDecoration(
                    hintText: 'Search files or actions...',
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
            ),

            // Filter Chips
            SizedBox(
              height: 50,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isSelected = _selectedFilterIndex == index;
                  return ActionChip(
                    label: Text(_filters[index]['label']!),
                    backgroundColor: isSelected
                        ? AppTheme.forestGreen
                        : Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? Colors.transparent
                            : Colors.grey.shade200,
                      ),
                    ),
                    onPressed: () =>
                        setState(() => _selectedFilterIndex = index),
                  );
                },
              ),
            ),

            // List Content
            Expanded(
              child: filesAsync.when(
                data: (files) {
                  // Apply filters
                  var filteredFiles = files;

                  // Filter by type
                  if (_selectedFilterIndex > 0) {
                    final filterType = _filters[_selectedFilterIndex]['type']!;
                    filteredFiles = files
                        .where((f) => f['file_type'] == filterType)
                        .toList();
                  }

                  // Filter by search query
                  if (_searchQuery.isNotEmpty) {
                    filteredFiles = filteredFiles
                        .where(
                          (f) => (f['file_name'] as String)
                              .toLowerCase()
                              .contains(_searchQuery.toLowerCase()),
                        )
                        .toList();
                  }

                  if (filteredFiles.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox,
                            size: 64,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'No files found matching "$_searchQuery"'
                                : 'No files yet',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 16,
                            ),
                          ),
                          if (_searchQuery.isEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Start scanning or uploading documents',
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }

                  final groupedFiles = _groupFilesByPeriod(filteredFiles);

                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(userFilesProvider);
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: groupedFiles.length,
                      itemBuilder: (context, groupIndex) {
                        final groupKey = groupedFiles.keys.elementAt(
                          groupIndex,
                        );
                        final groupFiles = groupedFiles[groupKey]!;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (groupIndex == 0) const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                                bottom: 8,
                              ),
                              child: Text(
                                groupKey.toUpperCase(),
                                style: TextStyle(
                                  color: groupKey == 'Today'
                                      ? AppTheme.forestGreen
                                      : Colors.grey,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            ...groupFiles.map(
                              (file) => _buildHistoryItem(file),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red.shade300,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading files',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        error.toString(),
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(Map<String, dynamic> file) {
    final fileInfo = _getFileIconAndColor(file['file_type'] as String);
    final createdAt = DateTime.parse(file['created_at'] as String);
    final formattedDate = DateFormat('MMM d, y').format(createdAt);
    final fileSize = _formatFileSize(file['file_size'] as int?);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.forestGreen.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: (fileInfo['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              fileInfo['icon'] as IconData,
              color: fileInfo['color'] as Color,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file['file_name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: AppTheme.textDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '$formattedDate • $fileSize',
                  style: const TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (file['is_favorite'] == true)
            const Icon(Icons.star, color: Colors.amber, size: 20),
          const SizedBox(width: 4),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: Colors.grey),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Row(
                  children: [
                    Icon(Icons.star_border, size: 20),
                    SizedBox(width: 12),
                    Text('Favorite'),
                  ],
                ),
                onTap: () async {
                  final user = ref.read(authStateProvider).value;
                  if (user?.id != null) {
                    await StorageService().toggleFavorite(
                      file['id'] as String,
                      user!.id,
                      !(file['is_favorite'] as bool? ?? false),
                    );
                    ref.invalidate(userFilesProvider);
                  }
                },
              ),
              PopupMenuItem(
                child: const Row(
                  children: [
                    Icon(Icons.delete_outline, size: 20, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
                onTap: () async {
                  final user = ref.read(authStateProvider).value;
                  if (user?.id != null) {
                    await StorageService().softDeleteFile(
                      file['id'] as String,
                      user!.id,
                    );
                    ref.invalidate(userFilesProvider);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
