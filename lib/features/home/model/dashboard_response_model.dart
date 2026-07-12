import 'dart:convert';

DashboardResponseModel dashboardResponseModelFromJson(String str) =>
    DashboardResponseModel.fromJson(json.decode(str));

String dashboardResponseModelToJson(DashboardResponseModel data) =>
    json.encode(data.toJson());

class DashboardResponseModel {
  String status;
  Data data;

  DashboardResponseModel({required this.status, required this.data});

  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) =>
      DashboardResponseModel(
        status: json["status"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {"status": status, "data": data.toJson()};
}

class Data {
  int totalCreditHours;
  bool closestUpcomingExam;
  String cgpa;
  int coursesInYourGrade;

  Data({
    required this.totalCreditHours,
    required this.closestUpcomingExam,
    required this.cgpa,
    required this.coursesInYourGrade,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    totalCreditHours: json["total_credit_hours"],
    closestUpcomingExam: json["closest_upcoming_exam"],
    cgpa: json["cgpa"],
    coursesInYourGrade: json["courses_in_your_grade"],
  );

  Map<String, dynamic> toJson() => {
    "total_credit_hours": totalCreditHours,
    "closest_upcoming_exam": closestUpcomingExam,
    "cgpa": cgpa,
    "courses_in_your_grade": coursesInYourGrade,
  };
}
