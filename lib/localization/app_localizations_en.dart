// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Text Recognition';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get selectFromGallery => 'Select from Gallery';

  @override
  String get analyzing => 'Analyzing image...';

  @override
  String get textRecognized => 'Recognized Text';

  @override
  String get noTextFound => 'No text found in the image';

  @override
  String get error => 'Error';

  @override
  String get errorAnalyzing => 'Error analyzing image';

  @override
  String get history => 'History';

  @override
  String get noHistory => 'No history available';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get date => 'Date';

  @override
  String get deleteConfirmation =>
      'Are you sure you want to delete this result?';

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

/// The translations for English, as used in the United States (`en_US`).
class AppLocalizationsEnUs extends AppLocalizationsEn {
  AppLocalizationsEnUs() : super('en_US');

  @override
  String get appTitle => 'Text Recognition';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get selectFromGallery => 'Select from Gallery';

  @override
  String get analyzing => 'Analyzing image...';

  @override
  String get textRecognized => 'Recognized Text';

  @override
  String get noTextFound => 'No text found in the image';

  @override
  String get error => 'Error';

  @override
  String get errorAnalyzing => 'Error analyzing image';

  @override
  String get history => 'History';

  @override
  String get noHistory => 'No history available';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get date => 'Date';

  @override
  String get deleteConfirmation =>
      'Are you sure you want to delete this result?';

  @override
  String get select => 'Select';

  @override
  String get deleteSelected => 'Delete selected';

  @override
  String deleteSelectedConfirmation(int count) {
    return 'Delete $count selected item(s)?';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String selected(int count) {
    return '$count selected';
  }
}
