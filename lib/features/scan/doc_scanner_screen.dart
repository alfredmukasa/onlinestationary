import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../core/theme/app_theme.dart';
import '../../core/services/storage_service.dart';
// import '../../core/services/ocr_service.dart'; // Future integration
import '../auth/presentation/auth_provider.dart';

class DocScannerScreen extends ConsumerStatefulWidget {
  const DocScannerScreen({super.key});

  @override
  ConsumerState<DocScannerScreen> createState() => _DocScannerScreenState();
}

class _DocScannerScreenState extends ConsumerState<DocScannerScreen>
    with WidgetsBindingObserver {
  // Mobile: ML Kit
  DocumentScanner? _documentScanner;

  // Desktop: Camera
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  FlashMode _flashMode = FlashMode.auto;

  // Common
  final List<File> _capturedImages = []; // Unified list
  bool _isSaving = false;
  bool _isBatchMode = false; // For camera mode mainly

  bool get _isMobile => Platform.isAndroid || Platform.isIOS;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_isMobile) {
      _initializeMobileScanner();
    } else {
      _initializeDesktopCamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _documentScanner?.close();
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_isMobile) {
      final CameraController? cameraController = _controller;
      if (cameraController == null || !cameraController.value.isInitialized) {
        return;
      }
      if (state == AppLifecycleState.inactive) {
        cameraController.dispose();
      } else if (state == AppLifecycleState.resumed) {
        _initializeDesktopCamera();
      }
    }
  }

  // --- Mobile Implementation ---

  void _initializeMobileScanner() {
    final options = DocumentScannerOptions(
      documentFormat: DocumentFormat
          .jpeg, // or pdf, but we want to stitch manually for flexibility
      mode: ScannerMode.full, // Edge detection, auto capture, etc.
      pageLimit:
          99, // Set to a sufficient positive number as 0 causes crash on latest version
      isGalleryImport: true,
    );
    _documentScanner = DocumentScanner(options: options);
  }

  Future<void> _startMobileScan() async {
    try {
      final result = await _documentScanner?.scanDocument();
      if (result?.images.isNotEmpty == true) {
        setState(() {
          _capturedImages.addAll(result!.images.map((path) => File(path)));
        });
        // Auto-process or let user review?
        // Let's show a preview dialog or just process immediately if batch is done.
        // For professional feel, let's process immediately for now.
        _processAndSave();
      }
    } catch (e) {
      print('Error scanning: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to start scanner: $e')));
      }
    }
  }

  // --- Desktop Implementation ---

  Future<void> _initializeDesktopCamera() async {
    await Permission.camera.request();
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _controller = CameraController(
          _cameras!.first,
          ResolutionPreset.high,
          enableAudio: false,
        );
        await _controller!.initialize();
        if (mounted) setState(() => _isCameraInitialized = true);
      }
    } catch (e) {
      print('Camera error: $e');
    }
  }

  Future<void> _takePictureDesktop() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    if (_controller!.value.isTakingPicture) return;

    try {
      final file = await _controller!.takePicture();
      setState(() {
        _capturedImages.add(File(file.path));
      });

      if (!_isBatchMode) {
        _processAndSave();
      }
    } catch (e) {
      print('Error taking picture: $e');
    }
  }

  // --- Common Logic ---

  Future<File> _createPdf(List<File> images) async {
    final pdf = pw.Document();

    for (var imageFile in images) {
      final image = pw.MemoryImage(imageFile.readAsBytesSync());
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Center(child: pw.Image(image));
          },
        ),
      );
    }

    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/scan_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<void> _processAndSave() async {
    if (_capturedImages.isEmpty) return;

    setState(() => _isSaving = true);

    try {
      final storageService = StorageService();
      final user = ref.read(authStateProvider).value;
      final userId = user?.id;

      if (userId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Please login to save')));
        setState(() => _isSaving = false);
        return;
      }

      // If multiple images, create PDF
      if (_capturedImages.length > 1) {
        final pdfFile = await _createPdf(_capturedImages);
        final fileSize = await pdfFile.length();
        final url = await storageService.uploadFile(pdfFile, 'scans', userId);

        if (url != null) {
          // Create user_files record
          final fileId = await storageService.saveUserFile(
            userId: userId,
            fileName: 'scan_${DateTime.now().millisecondsSinceEpoch}.pdf',
            fileType: 'pdf',
            storageBucket: 'scans',
            publicUrl: url,
            fileSize: fileSize,
            mimeType: 'application/pdf',
            storagePath:
                '$userId/scan_${DateTime.now().millisecondsSinceEpoch}.pdf',
            metadata: {
              'page_count': _capturedImages.length,
              'scan_type': 'document_pdf',
            },
          );

          // Create scan record
          if (fileId != null) {
            await storageService.saveScanRecord(
              userId: userId,
              fileId: fileId,
              imageUrl: url,
              scanType: 'document',
              pageCount: _capturedImages.length,
              metadata: {'page_count': _capturedImages.length},
            );
          }
        }
      } else {
        // Single image
        final file = _capturedImages.first;
        final fileSize = await file.length();
        final url = await storageService.uploadFile(file, 'scans', userId);

        if (url != null) {
          // Create user_files record
          final fileId = await storageService.saveUserFile(
            userId: userId,
            fileName: 'scan_${DateTime.now().millisecondsSinceEpoch}.jpg',
            fileType: 'image',
            storageBucket: 'scans',
            publicUrl: url,
            fileSize: fileSize,
            mimeType: 'image/jpeg',
            storagePath:
                '$userId/scan_${DateTime.now().millisecondsSinceEpoch}.jpg',
            metadata: {
              'original_name': file.uri.pathSegments.last,
              'scan_type': 'document',
            },
          );

          // Create scan record
          if (fileId != null) {
            await storageService.saveScanRecord(
              userId: userId,
              fileId: fileId,
              imageUrl: url,
              scanType: 'document',
              metadata: {'original_name': file.uri.pathSegments.last},
            );
          }
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Scan saved successfully!')),
        );
        setState(() {
          _capturedImages.clear();
          _isSaving = false;
        });
      }
    } catch (e) {
      print('Error saving: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isMobile ? _buildMobileUI() : _buildDesktopUI();
  }

  Widget _buildMobileUI() {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text(
          'Smart Scanner',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.document_scanner,
                size: 64,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Professional Document Scanner',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 48),
              child: Text(
                'Use advanced Al-powered edge detection, perspective correction, and filters.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: _startMobileScan,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Start Scan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                textStyle: const TextStyle(fontSize: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            if (_isSaving)
              const Padding(
                padding: EdgeInsets.only(top: 32),
                child: CircularProgressIndicator(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopUI() {
    // Reuse previous camera UI logic here
    if (!_isCameraInitialized || _controller == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera Feed
          Positioned.fill(child: CameraPreview(_controller!)),

          // Simple Overlay (No ML features on Desktop)
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Basic Mode (Desktop)',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          // Controls
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 32),
                  onPressed: () => context.pop(),
                ),
                GestureDetector(
                  onTap: _takePictureDesktop,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      color: Colors.transparent,
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                // Batch mode toggle
                IconButton(
                  icon: Icon(
                    Icons.copy,
                    color: _isBatchMode ? AppTheme.primary : Colors.white,
                    size: 32,
                  ),
                  onPressed: () => setState(() => _isBatchMode = !_isBatchMode),
                ),
              ],
            ),
          ),

          if (_isSaving) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildCorner(Alignment alignment) {
    // ... helper from before (omitted for brevity if unneeded on mobile)
    return const SizedBox.shrink();
  }
}
