class ExpenseModel {
  final String id;
  final double amount;
  final DateTime date;
  final String merchant;
  final String category;
  final String imagePath;
  final DateTime createdAt;

  ExpenseModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.merchant,
    required this.category,
    required this.imagePath,
    required this.createdAt,
  });
}
