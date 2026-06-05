import 'dart:io';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

class MLService {
  late final ImageLabeler _imageLabeler;

  MLService() {
    final options = ImageLabelerOptions(confidenceThreshold: 0.7);
    _imageLabeler = ImageLabeler(options: options);
  }

  Future<(String, double)> labelImage(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final List<ImageLabel> labels = await _imageLabeler.processImage(inputImage);

    if (labels.isEmpty) {
      throw Exception('No objects recognized');
    }

    final topLabel = labels.first;
    return (topLabel.label, topLabel.confidence);
  }

  void dispose() {
    _imageLabeler.close();
  }
}