class AcademicFeeModel {
  const AcademicFeeModel({
    required this.isPaid,
    required this.title,
    required this.year,
    required this.amount,
    this.paidDate,
  });

  final bool isPaid;
  final String title;
  final String year;
  final int amount;
  final String? paidDate;
}
