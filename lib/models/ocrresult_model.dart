class OcrResultModel {
  final String imagePath;
  final DateTime createdAt;
  final List<String> listResults;

  OcrResultModel({
    required this.imagePath,
    required this.createdAt,
    required this.listResults,
  });
}
