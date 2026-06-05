// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'LensGo';

  @override
  String get homeSubtitle => '¿Qué objeto quieres reconocer?';

  @override
  String get takePhoto => 'Tomar Foto';

  @override
  String get selectGallery => 'Seleccionar de Galería';

  @override
  String get viewHistory => 'Ver Historial';

  @override
  String get scanningTitle => 'Reconociendo objeto';

  @override
  String get analyzing => 'Analizando imagen...';

  @override
  String get permissionDenied => 'Permiso denegado. No se puede continuar.';

  @override
  String get noImageSelected => 'No seleccionaste ninguna imagen.';

  @override
  String get errorModelDownload =>
      'Descargando modelo de IA... Reintenta en unos segundos.';

  @override
  String get errorGeneric => 'No se pudo reconocer el objeto.';

  @override
  String confidenceLabel(String percent) {
    return '$percent% de confianza';
  }

  @override
  String get goBack => 'Volver';

  @override
  String get historyTitle => 'Historial';

  @override
  String get noRecords => 'No hay registros aún.';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';
}
