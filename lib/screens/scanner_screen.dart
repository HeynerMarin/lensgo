import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../services/ml_service.dart';
import '../services/tts_service.dart';
import '../services/storage_service.dart';
import '../models/recognition_record.dart';
import '../utils/permission_helper.dart';
import '../l10n/app_localizations.dart';

class ScannerScreen extends StatefulWidget {
  final ImageSource source;
  const ScannerScreen({super.key, required this.source});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _isProcessing = false;
  String _resultMessage = '';
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();
  late final MLService _mlService;
  late final TTSService _ttsService;
  late final StorageService _storageService;

  @override
  void initState() {
    super.initState();
    _mlService = MLService();
    _ttsService = TTSService();
    _storageService = StorageService();
    _pickAndProcessImage();
  }

  Future<void> _pickAndProcessImage() async {
    setState(() => _isProcessing = true);

    final loc = AppLocalizations.of(context)!;

    bool hasPermission;
    if (widget.source == ImageSource.camera) {
      hasPermission = await PermissionHelper.requestCameraPermission();
    } else {
      hasPermission = await PermissionHelper.requestGalleryPermission();
    }

    if (!hasPermission) {
      setState(() {
        _resultMessage = loc.permissionDenied;
        _isProcessing = false;
      });
      return;
    }

    final XFile? imageFile = await _picker.pickImage(source: widget.source);
    if (imageFile == null) {
      setState(() {
        _resultMessage = loc.noImageSelected;
        _isProcessing = false;
      });
      return;
    }

    _imagePath = imageFile.path;

    try {
      final File file = File(imageFile.path);
      final (label, confidence) = await _mlService.labelImage(file);

      HapticFeedback.mediumImpact();
      final record = RecognitionRecord(
        label: label,
        confidence: confidence,
        timestamp: DateTime.now(),
      );
      await _storageService.addRecord(record);

      setState(() {
        _resultMessage = '$label (${(confidence * 100).toStringAsFixed(1)}%)';
        _isProcessing = false;
      });

      await _ttsService.speak(label);
      HapticFeedback.selectionClick();
    } on Exception catch (e) {
      String errorMsg;
      if (e.toString().contains('model') || e.toString().contains('download')) {
        errorMsg = loc.errorModelDownload;
      } else {
        errorMsg = loc.errorGeneric;
      }
      setState(() {
        _resultMessage = errorMsg;
        _isProcessing = false;
      });
    } catch (e) {
      setState(() {
        _resultMessage = loc.errorGeneric;
        _isProcessing = false;
      });
    } finally {
      _deleteTempImage();
    }
  }

  void _deleteTempImage() {
    if (_imagePath != null) {
      final file = File(_imagePath!);
      if (file.existsSync()) {
        file.deleteSync();
      }
      _imagePath = null;
    }
  }

  @override
  void dispose() {
    _mlService.dispose();
    _ttsService.stop();
    _deleteTempImage();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return PopScope(
      canPop: !_isProcessing,
      child: Scaffold(
        appBar: AppBar(title: Text(loc.scanningTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isProcessing)
                  Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 20),
                      Text(
                        loc.analyzing,
                        style: const TextStyle(fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
                      const Icon(Icons.check_circle, size: 80, color: Colors.green),
                      const SizedBox(height: 20),
                      Text(
                        _resultMessage,
                        style: const TextStyle(fontSize: 24),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(loc.goBack),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}