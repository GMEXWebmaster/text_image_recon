class ScanResult {
  final int? id;
  final String imagePath;
  final String recognizedText;
  final String? imageLabels; // Etiquetas de la imagen (ej: "perro, mascota, animal")
  final DateTime date;

  ScanResult({
    this.id,
    required this.imagePath,
    required this.recognizedText,
    this.imageLabels,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagePath': imagePath,
      'recognizedText': recognizedText,
      'imageLabels': imageLabels,
      'date': date.toIso8601String(),
    };
  }

  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      id: map['id'] as int?,
      imagePath: map['imagePath'] as String,
      recognizedText: map['recognizedText'] as String,
      imageLabels: map['imageLabels'] as String?, // Puede ser null si la columna no existe en BD vieja
      date: DateTime.parse(map['date'] as String),
    );
  }
}

