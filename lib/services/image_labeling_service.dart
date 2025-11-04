import 'dart:io';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

/// Servicio de etiquetado de imágenes usando ML Kit
/// Identifica objetos, escenas, actividades y otros conceptos en imágenes
/// Funciona completamente on-device, sin necesidad de internet
class ImageLabelingService {
  final ImageLabeler _imageLabeler;

  ImageLabelingService() 
      : _imageLabeler = ImageLabeler(
          options: ImageLabelerOptions(
            confidenceThreshold: 0.5, // Confianza mínima del 50%
          ),
        );

  /// Etiqueta una imagen identificando objetos, escenas, etc.
  /// 
  /// Retorna una lista de etiquetas con su nivel de confianza
  /// Ejemplo: ["perro", "mascota", "animal"] con confianzas [0.95, 0.87, 0.72]
  Future<List<ImageLabel>> labelImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFilePath(imageFile.path);
      final labels = await _imageLabeler.processImage(inputImage);
      
      return labels;
    } catch (e) {
      throw Exception('Error al etiquetar la imagen: $e');
    }
  }

  /// Obtiene las etiquetas como texto formateado
  /// 
  /// Formato: "Etiqueta1 (95%), Etiqueta2 (87%)"
  Future<String> getLabelsAsText(File imageFile) async {
    try {
      final labels = await labelImage(imageFile);
      
      if (labels.isEmpty) {
        return 'No se encontraron etiquetas en la imagen';
      }

      final labelsText = labels
          .map((label) => 
              '${label.label} (${(label.confidence * 100).toStringAsFixed(0)}%)')
          .join(', ');
      
      return labelsText;
    } catch (e) {
      throw Exception('Error al obtener etiquetas: $e');
    }
  }

  /// Obtiene solo las etiquetas principales (top 3)
  Future<List<String>> getTopLabels(File imageFile, {int topN = 3}) async {
    try {
      final labels = await labelImage(imageFile);
      
      return labels
          .take(topN)
          .map((label) => label.label)
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Método para liberar recursos
  Future<void> dispose() async {
    await _imageLabeler.close();
  }
}

