import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundLight.withOpacity(0.95),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.textDark),
          onPressed: () => context.go('/'),
        ),
        title: const Text(
          'All Tools',
          style: TextStyle(
            color: AppTheme.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppTheme.textDark),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: 'Document Processing',
              tools: [
                _ToolItem(
                  title: 'OCR Scanner',
                  subtitle: 'Extract text',
                  icon: Icons.document_scanner,
                  color: Colors.green,
                  onTap: () => context.push('/doc-scanner'),
                ),
                _ToolItem(
                  title: 'PDF Merge',
                  subtitle: 'Combine PDFs',
                  icon: Icons.merge_type,
                  color: Colors.blue,
                  onTap: () => context.push('/pdf-tools'),
                ),
                _ToolItem(
                  title: 'Doc Signer',
                  subtitle: 'Digital Signatures',
                  icon: Icons.edit_document,
                  color: Colors.purple,
                  onTap: () {},
                ),
                _ToolItem(
                  title: 'PDF Compress',
                  subtitle: 'Reduce size',
                  icon: Icons.compress,
                  color: Colors.orange,
                  onTap: () => context.push('/pdf-tools'),
                ),
              ],
            ),
            _buildSection(
              title: 'Media Conversion',
              tools: [
                _ToolItem(
                  title: 'Video to GIF',
                  subtitle: 'Create animations',
                  icon: Icons.gif,
                  color: Colors.pink,
                  onTap: () => context.push('/file-converter'),
                ),
                _ToolItem(
                  title: 'Image Resizer',
                  subtitle: 'Change dims',
                  icon: Icons.photo_size_select_large,
                  color: Colors.teal,
                  onTap: () {},
                ),
                _ToolItem(
                  title: 'Audio Converter',
                  subtitle: 'MP4 to MP3',
                  icon: Icons.audio_file,
                  color: Colors.deepPurple,
                  onTap: () => context.push('/file-converter'),
                ),
              ],
            ),
            _buildSection(
              title: 'Web Tools',
              tools: [
                _ToolItem(
                  title: 'URL to PDF',
                  subtitle: 'Save web pages',
                  icon: Icons.http,
                  color: Colors.indigo,
                  onTap: () {},
                ),
                _ToolItem(
                  title: 'QR Generator',
                  subtitle: 'Make QR codes',
                  icon: Icons.qr_code_2,
                  color: Colors.black87,
                  onTap: () {},
                ),
                _ToolItem(
                  title: 'Speed Test',
                  subtitle: 'Check network',
                  icon: Icons.speed,
                  color: Colors.red,
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> tools}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(color: AppTheme.primary),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: tools.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) => tools[index],
          ),
        ),
      ],
    );
  }
}

class _ToolItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ToolItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              // No color here to allow InkWell ripple
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 80,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 28),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppTheme.textDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
