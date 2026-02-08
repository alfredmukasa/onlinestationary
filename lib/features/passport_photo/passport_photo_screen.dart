import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/storage_service.dart';
import '../auth/presentation/auth_provider.dart';

class PassportPhotoScreen extends ConsumerStatefulWidget {
  const PassportPhotoScreen({super.key});

  @override
  ConsumerState<PassportPhotoScreen> createState() =>
      _PassportPhotoScreenState();
}

class _PassportPhotoScreenState extends ConsumerState<PassportPhotoScreen> {
  // ========== State Variables ==========
  File? _imageFile;
  bool _isProcessing = false;
  bool _isValid = false;
  String? _validationMessage;
  int _selectedSizeIndex = 0;
  bool _removeBackground = true;
  bool _autoEnhance = false;

  // ========== Constants ==========
  final ImagePicker _picker = ImagePicker();
  late final FaceDetector _faceDetector;

  final List<Map<String, String>> _sizes = [
    {'label': '2x2"', 'region': 'US'},
    {'label': '35x45\nmm', 'region': 'EU'},
    {'label': '35x45\nmm', 'region': 'UK'},
    {'label': '50x70\nmm', 'region': 'CA'},
    {'label': '33x48\nmm', 'region': 'CN'},
  ];

  // ========== Lifecycle Methods ==========
  @override
  void initState() {
    super.initState();
    _initializeFaceDetector();
  }

  @override
  void dispose() {
    _faceDetector.close();
    super.dispose();
  }

  void _initializeFaceDetector() {
    final options = FaceDetectorOptions(
      enableContours: true,
      enableLandmarks: true,
    );
    _faceDetector = FaceDetector(options: options);
  }

  // ========== Permission Handling ==========
  Future<bool> _requestPermission(ImageSource source) async {
    try {
      PermissionStatus status;

      if (source == ImageSource.camera) {
        status = await Permission.camera.request();
      } else {
        // Gallery permissions - handle different Android versions
        if (Platform.isAndroid) {
          status = await Permission.photos.request();
          // Fallback to storage for older Android versions
          if (!status.isGranted) {
            status = await Permission.storage.request();
          }
        } else {
          status = await Permission.photos.request();
        }
      }

      if (!status.isGranted && !status.isLimited) {
        _showPermissionDeniedMessage(source, status);
        return false;
      }

      return true;
    } catch (e) {
      _showError('Permission error: $e');
      return false;
    }
  }

  void _showPermissionDeniedMessage(
    ImageSource source,
    PermissionStatus status,
  ) {
    if (!mounted) return;

    final permissionName = source == ImageSource.camera ? 'camera' : 'photo';
    final message = status.isPermanentlyDenied
        ? 'Permission permanently denied. Please enable $permissionName access in app settings.'
        : 'Permission denied. Please allow $permissionName access.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: status.isPermanentlyDenied
            ? SnackBarAction(label: 'Settings', onPressed: openAppSettings)
            : null,
      ),
    );
  }

  // ========== Image Picking ==========
  Future<void> _pickImage(ImageSource source) async {
    try {
      // Request permission first
      final hasPermission = await _requestPermission(source);
      if (!hasPermission) return;

      // Pick image
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 100,
      );

      if (pickedFile != null) {
        await _cropImage(File(pickedFile.path));
      }
    } catch (e) {
      _showError('Error picking image: $e');
    }
  }

  // ========== Image Cropping ==========
  Future<void> _cropImage(File imageFile) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 35, ratioY: 45),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Passport Photo',
            toolbarColor: AppTheme.primary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(title: 'Crop Passport Photo'),
        ],
      );

      if (croppedFile != null) {
        setState(() {
          _imageFile = File(croppedFile.path);
          _isProcessing = true;
        });
        await _validatePhoto(_imageFile!);
      }
    } catch (e) {
      _showError('Error cropping image: $e');
    }
  }

  // ========== Face Detection & Validation ==========
  Future<void> _validatePhoto(File image) async {
    setState(() {
      _validationMessage = 'Analyzing face...';
      _isValid = false;
    });

    try {
      final inputImage = InputImage.fromFile(image);
      final faces = await _faceDetector.processImage(inputImage);

      if (faces.isEmpty) {
        setState(() {
          _validationMessage = 'No face detected. Please try again.';
          _isProcessing = false;
          _isValid = false;
        });
        return;
      }

      if (faces.length > 1) {
        setState(() {
          _validationMessage =
              'Multiple faces detected. Please ensure only one person is in the frame.';
          _isProcessing = false;
          _isValid = false;
        });
        return;
      }

      // Face detected successfully
      setState(() {
        _validationMessage = 'Face detected! Photo looks good.';
        _isValid = true;
        _isProcessing = false;
      });
    } catch (e) {
      setState(() {
        _validationMessage = 'Error validating photo: $e';
        _isProcessing = false;
        _isValid = false;
      });
    }
  }

  // ========== Save Functionality ==========
  Future<void> _processAndSave() async {
    if (_imageFile == null || !_isValid) return;

    setState(() => _isProcessing = true);

    try {
      final user = ref.read(authStateProvider).value;
      if (user?.id == null) {
        _showError('Please login to save');
        return;
      }

      final storageService = StorageService();

      // Upload file to storage
      final url = await storageService.uploadFile(
        _imageFile!,
        'passport-photos',
        user!.id,
      );

      if (url != null) {
        final fileSize = await _imageFile!.length();

        // Create user_files record first
        final fileId = await storageService.saveUserFile(
          userId: user.id,
          fileName:
              'passport_photo_${DateTime.now().millisecondsSinceEpoch}.jpg',
          fileType: 'image',
          storageBucket: 'passport-photos',
          publicUrl: url,
          fileSize: fileSize,
          mimeType: 'image/jpeg',
          storagePath:
              '${user.id}/passport_photo_${DateTime.now().millisecondsSinceEpoch}.jpg',
          metadata: {
            'region': _sizes[_selectedSizeIndex]['region'],
            'size_label': _sizes[_selectedSizeIndex]['label'],
            'auto_enhance': _autoEnhance,
            'remove_bg': _removeBackground,
            'scan_type': 'passport_photo',
          },
        );

        // Create scan record with file_id reference
        if (fileId != null) {
          await storageService.saveScanRecord(
            userId: user.id,
            fileId: fileId,
            imageUrl: url,
            scanType: 'passport_photo',
            metadata: {
              'region': _sizes[_selectedSizeIndex]['region'],
              'size_label': _sizes[_selectedSizeIndex]['label'],
              'auto_enhance': _autoEnhance,
              'remove_bg': _removeBackground,
            },
          );
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Passport photo saved successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      _showError('Error saving: $e');
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  // ========== Helper Methods ==========
  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  // ========== UI Build Methods ==========
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildPhotoArea(),
                  if (_validationMessage != null) _buildValidationMessage(),
                  _buildQuickTips(),
                  const SizedBox(height: 24),
                  _buildSizeSelection(),
                  _buildSettings(),
                ],
              ),
            ),
          ),
          _buildBottomActionBar(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppTheme.textDark),
        onPressed: () => context.pop(),
      ),
      title: const Text(
        'Passport Photo',
        style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline, color: AppTheme.textDark),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildPhotoArea() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: AspectRatio(
        aspectRatio: 3 / 4,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isValid ? AppTheme.forestGreen : Colors.grey.shade200,
              width: _isValid ? 2 : 1,
            ),
          ),
          child: Stack(
            children: [
              // Image or Placeholder
              if (_imageFile != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.file(
                    _imageFile!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                )
              else
                _buildPlaceholder(),

              // Edit Button
              if (_imageFile != null)
                Positioned(
                  top: 16,
                  right: 16,
                  child: IconButton(
                    onPressed: () => _cropImage(_imageFile!),
                    icon: const Icon(Icons.crop, color: AppTheme.primary),
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add_a_photo,
              size: 40,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Upload your photo',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ensure your face is clearly\nvisible and centered.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.textLight),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => _pickImage(ImageSource.gallery),
                icon: const Icon(Icons.image),
                label: const Text('Gallery'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () => _pickImage(ImageSource.camera),
                icon: const Icon(Icons.camera_alt),
                label: const Text('Camera'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildValidationMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _isValid ? Colors.green.shade50 : Colors.red.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _isValid ? Colors.green : Colors.red),
        ),
        child: Row(
          children: [
            Icon(
              _isValid ? Icons.check_circle : Icons.error,
              color: _isValid ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _validationMessage!,
                style: TextStyle(
                  color: _isValid ? Colors.green.shade900 : Colors.red.shade900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickTips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickTip(Icons.wb_sunny_outlined, 'Good Light'),
          _buildQuickTip(Icons.face, 'Neutral Face'),
          _buildQuickTip(Icons.visibility_off_outlined, 'No Glasses'),
        ],
      ),
    );
  }

  Widget _buildQuickTip(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
        ),
      ],
    );
  }

  Widget _buildSizeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Select Size',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _sizes.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final isSelected = _selectedSizeIndex == index;
              final size = _sizes[index];
              return GestureDetector(
                onTap: () => setState(() => _selectedSizeIndex = index),
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? AppTheme.primary.withOpacity(0.1)
                            : Colors.grey.shade100,
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primary
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Stack(
                        children: [
                          Center(
                            child: Text(
                              size['label']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? AppTheme.textDark
                                    : Colors.grey.shade600,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: AppTheme.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      size['region']!,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSettings() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSettingTile(
            icon: Icons.auto_fix_high,
            title: 'Remove Background',
            subtitle: 'Replace with standard white background',
            value: _removeBackground,
            onChanged: (v) => setState(() => _removeBackground = v),
          ),
          const SizedBox(height: 12),
          _buildSettingTile(
            icon: Icons.tune,
            title: 'Auto-Enhance',
            subtitle: 'Adjust brightness and contrast',
            value: _autoEnhance,
            onChanged: (v) => setState(() => _autoEnhance = v),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: ElevatedButton.icon(
        onPressed: (_imageFile != null && _isValid && !_isProcessing)
            ? _processAndSave
            : null,
        icon: _isProcessing
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Icon(Icons.auto_awesome),
        label: Text(_isProcessing ? 'Processing...' : 'Generate Photo'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.forestGreen,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade300,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
