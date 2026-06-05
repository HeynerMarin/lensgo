// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'LensGo';

  @override
  String get homeSubtitle => 'What object do you want to recognize?';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get selectGallery => 'Select from Gallery';

  @override
  String get viewHistory => 'View History';

  @override
  String get scanningTitle => 'Recognizing object';

  @override
  String get analyzing => 'Analyzing image...';

  @override
  String get permissionDenied => 'Permission denied. Cannot continue.';

  @override
  String get noImageSelected => 'No image selected.';

  @override
  String get errorModelDownload =>
      'Downloading AI model... Retry in a few seconds.';

  @override
  String get errorGeneric => 'Could not recognize the object.';

  @override
  String confidenceLabel(String percent) {
    return '$percent% confidence';
  }

  @override
  String get goBack => 'Go Back';

  @override
  String get historyTitle => 'History';

  @override
  String get noRecords => 'No records yet.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';
}
