import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// Servicio de reconocimiento de texto usando ML Kit
/// Funciona completamente en el dispositivo (on-device)
/// No requiere conexión a internet ni API keys
class TextRecognitionService {
  final TextRecognizer _textRecognizer;

  TextRecognitionService() : _textRecognizer = TextRecognizer();

  /// Reconocimiento de texto desde un archivo de imagen
  /// Funciona completamente en el dispositivo, sin necesidad de internet
  /// Usa ML Kit Text Recognition que procesa todo localmente
  Future<String> recognizeTextFromImage(File imageFile) async {
    try {
      // Crear InputImage desde el archivo
      final inputImage = InputImage.fromFilePath(imageFile.path);
      
      // Procesar la imagen - esto se ejecuta completamente en el dispositivo
      final recognizedText = await _textRecognizer.processImage(inputImage);
      
      // Extraer el texto reconocido
      final extractedText = recognizedText.text;
      
      if (extractedText.isEmpty) {
        return 'No se encontró texto en la imagen';
      }
      
      return extractedText;
    } catch (e) {
      throw Exception('Error al analizar la imagen: $e');
    }
  }

  /// Método para liberar recursos del reconocedor de texto
  /// Debe llamarse cuando ya no se necesite el servicio
  Future<void> dispose() async {
    await _textRecognizer.close();
  }
}



