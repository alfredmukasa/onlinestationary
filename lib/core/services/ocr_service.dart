import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<String> extractText(File imageFile) async {
    if (!Platform.isAndroid && !Platform.isIOS) {
      return "OCR is currently only supported on mobile devices.";
    }

    final inputImage = InputImage.fromFile(imageFile);
    try {
      final RecognizedText recognizedText = await _textRecognizer.processImage(
        inputImage,
      );
      return recognizedText.text;
    } catch (e) {
      print('Error extracting text: $e');
      return 'Error extracting text: $e';
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}
