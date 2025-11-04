import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:text_image_recon/localization/app_localizations.dart';
import 'package:text_image_recon/models/scan_result.dart';
import 'package:text_image_recon/screens/history_screen.dart';
import 'package:text_image_recon/screens/result_screen.dart';
import 'package:text_image_recon/services/database_service.dart';
import 'package:text_image_recon/services/text_recognition_service.dart';
import 'package:text_image_recon/services/image_labeling_service.dart';
import 'package:text_image_recon/services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextRecognitionService _textRecognitionService;
  late final ImageLabelingService _imageLabelingService;
  bool _isAnalyzing = false;
  bool _useLabeling = true; // Toggle para etiquetado de imágenes (por defecto activado)

  @override
  void initState() {
    super.initState();
    _textRecognitionService = TextRecognitionService();
    _imageLabelingService = ImageLabelingService();
  }

  @override
  void dispose() {
    _textRecognitionService.dispose();
    _imageLabelingService.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() {
        _isAnalyzing = true;
      });

      final imageFile = File(image.path);
      final savedImagePath = await StorageService.saveImage(imageFile);

      // Extraer texto con ML Kit
      final recognizedText = await _textRecognitionService.recognizeTextFromImage(
        imageFile,
      );

      // Etiquetar imagen (identificar objetos, escenas, etc.)
      String? imageLabels;
      if (_useLabeling) {
        try {
          imageLabels = await _imageLabelingService.getLabelsAsText(imageFile);
        } catch (e) {
          // Si falla el etiquetado, continuar sin etiquetas
          imageLabels = null;
        }
      }

      final result = ScanResult(
        imagePath: savedImagePath,
        recognizedText: recognizedText,
        imageLabels: imageLabels,
        date: DateTime.now(),
      );

      await DatabaseService.instance.insertScanResult(result);

      if (!mounted) return;

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultScreen(result: result),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppLocalizations.of(context)!.errorAnalyzing}: $e',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  void _showImageSourceDialog() {
    final localizations = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(localizations.takePhoto),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(localizations.selectFromGallery),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appTitle),
        actions: [
          // Toggle para etiquetado de imágenes
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.label, size: 20),
                const SizedBox(width: 8),
                Switch(
                  value: _useLabeling,
                  onChanged: (value) {
                    setState(() {
                      _useLabeling = value;
                    });
                  },
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const HistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: _isAnalyzing
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    localizations.analyzing,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.document_scanner,
                      size: 80,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    localizations.appTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Captura una imagen o selecciona una de tu galería para reconocer el texto',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isAnalyzing ? null : _showImageSourceDialog,
        icon: const Icon(Icons.add_a_photo),
        label: Text(
          _isAnalyzing
              ? localizations.analyzing
              : localizations.takePhoto,
        ),
      ),
    );
  }
}

