import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('en', 'US'),
    Locale('es'),
    Locale('es', 'MX')
  ];

  /// Título de la aplicación
  ///
  /// In es_MX, this message translates to:
  /// **'Reconocimiento de Texto'**
  String get appTitle;

  /// Botón para tomar foto
  ///
  /// In es_MX, this message translates to:
  /// **'Tomar Foto'**
  String get takePhoto;

  /// Botón para seleccionar imagen de galería
  ///
  /// In es_MX, this message translates to:
  /// **'Seleccionar de Galería'**
  String get selectFromGallery;

  /// Mensaje mientras se analiza la imagen
  ///
  /// In es_MX, this message translates to:
  /// **'Analizando imagen...'**
  String get analyzing;

  /// Título de la sección de texto reconocido
  ///
  /// In es_MX, this message translates to:
  /// **'Texto Reconocido'**
  String get textRecognized;

  /// Mensaje cuando no se encuentra texto
  ///
  /// In es_MX, this message translates to:
  /// **'No se encontró texto en la imagen'**
  String get noTextFound;

  /// Título de error
  ///
  /// In es_MX, this message translates to:
  /// **'Error'**
  String get error;

  /// Mensaje de error al analizar
  ///
  /// In es_MX, this message translates to:
  /// **'Error al analizar la imagen'**
  String get errorAnalyzing;

  /// Título de historial
  ///
  /// In es_MX, this message translates to:
  /// **'Historial'**
  String get history;

  /// Mensaje cuando no hay historial
  ///
  /// In es_MX, this message translates to:
  /// **'No hay historial disponible'**
  String get noHistory;

  /// Botón eliminar
  ///
  /// In es_MX, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// Botón guardar
  ///
  /// In es_MX, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Botón cancelar
  ///
  /// In es_MX, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// Etiqueta de fecha
  ///
  /// In es_MX, this message translates to:
  /// **'Fecha'**
  String get date;

  /// Mensaje de confirmación para eliminar
  ///
  /// In es_MX, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar este resultado?'**
  String get deleteConfirmation;

  /// Botón para activar modo selección
  ///
  /// In es_MX, this message translates to:
  /// **'Seleccionar'**
  String get select;

  /// Botón para eliminar elementos seleccionados
  ///
  /// In es_MX, this message translates to:
  /// **'Eliminar seleccionados'**
  String get deleteSelected;

  /// Mensaje de confirmación para eliminar múltiples elementos
  ///
  /// In es_MX, this message translates to:
  /// **'¿Eliminar {count} elemento(s) seleccionado(s)?'**
  String deleteSelectedConfirmation(int count);

  /// Botón para seleccionar todos los elementos
  ///
  /// In es_MX, this message translates to:
  /// **'Seleccionar todo'**
  String get selectAll;

  /// Botón para deseleccionar todos los elementos
  ///
  /// In es_MX, this message translates to:
  /// **'Deseleccionar todo'**
  String get deselectAll;

  /// Contador de elementos seleccionados
  ///
  /// In es_MX, this message translates to:
  /// **'{count} seleccionado(s)'**
  String selected(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'US':
            return AppLocalizationsEnUs();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
