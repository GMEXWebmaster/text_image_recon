// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Reconocimiento de Texto';

  @override
  String get takePhoto => 'Tomar Foto';

  @override
  String get selectFromGallery => 'Seleccionar de Galería';

  @override
  String get analyzing => 'Analizando imagen...';

  @override
  String get textRecognized => 'Texto Reconocido';

  @override
  String get noTextFound => 'No se encontró texto en la imagen';

  @override
  String get error => 'Error';

  @override
  String get errorAnalyzing => 'Error al analizar la imagen';

  @override
  String get history => 'Historial';

  @override
  String get noHistory => 'No hay historial disponible';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get date => 'Fecha';

  @override
  String get deleteConfirmation =>
      '¿Estás seguro de que deseas eliminar este resultado?';

  @override
  String get select => 'Seleccionar';

  @override
  String get deleteSelected => 'Eliminar seleccionados';

  @override
  String deleteSelectedConfirmation(int count) {
    return '¿Eliminar $count elemento(s) seleccionado(s)?';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String selected(int count) {
    return '$count seleccionado(s)';
  }
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get appTitle => 'Reconocimiento de Texto';

  @override
  String get takePhoto => 'Tomar Foto';

  @override
  String get selectFromGallery => 'Seleccionar de Galería';

  @override
  String get analyzing => 'Analizando imagen...';

  @override
  String get textRecognized => 'Texto Reconocido';

  @override
  String get noTextFound => 'No se encontró texto en la imagen';

  @override
  String get error => 'Error';

  @override
  String get errorAnalyzing => 'Error al analizar la imagen';

  @override
  String get history => 'Historial';

  @override
  String get noHistory => 'No hay historial disponible';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get date => 'Fecha';

  @override
  String get deleteConfirmation =>
      '¿Estás seguro de que deseas eliminar este resultado?';

  @override
  String get select => 'Seleccionar';

  @override
  String get deleteSelected => 'Eliminar seleccionados';

  @override
  String deleteSelectedConfirmation(int count) {
    return '¿Eliminar $count elemento(s) seleccionado(s)?';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String selected(int count) {
    return '$count seleccionado(s)';
  }
}
