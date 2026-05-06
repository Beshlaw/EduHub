class AcademicFeeModel {
  const AcademicFeeModel({
    required this.isPaid,
    required this.title,
    required this.year,
    required this.amount,
    this.paidDate,
    required this.id,
  });
  final int id;
  final bool isPaid;
  final String title;
  final String year;
  final int amount;
  final String? paidDate;
}
