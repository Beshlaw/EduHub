import 'dart:convert';

ProfileResponseModel profileResponseModelFromJson(String str) =>
    ProfileResponseModel.fromJson(json.decode(str));

String profileResponseModelToJson(ProfileResponseModel data) =>
    json.encode(data.toJson());

class ProfileResponseModel {
  String status;
  Data data;

  ProfileResponseModel({required this.status, required this.data});

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      ProfileResponseModel(
        status: json["status"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {"status": status, "data": data.toJson()};
}

class Data {
  String username;
  String fname;
  String lname;
  String afname;
  String alname;
  int nationalId;
  DateTime dob;
  int grade;
  String address;
  String faculty;
  String department;
  String city;
  String year;
  int phone;
  String government;
  String gender;
  String emailAddress;
  String image;

  Data({
    required this.username,
    required this.fname,
    required this.lname,
    required this.afname,
    required this.alname,
    required this.nationalId,
    required this.dob,
    required this.grade,
    required this.address,
    required this.faculty,
    required this.department,
    required this.city,
    required this.year,
    required this.phone,
    required this.government,
    required this.gender,
    required this.emailAddress,
    required this.image,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    username: json["username"],
    fname: json["fname"],
    lname: json["lname"],
    afname: json["Afname"],
    alname: json["Alname"],
    nationalId: json["national_id"],
    dob: DateTime.parse(json["dob"]),
    grade: json["grade"],
    address: json["address"],
    faculty: json["faculty"],
    department: json["department"],
    city: json["city"],
    year: json["year"],
    phone: json["phone"],
    government: json["government"],
    gender: json["gender"],
    emailAddress: json["email_address"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "fname": fname,
    "lname": lname,
    "Afname": afname,
    "Alname": alname,
    "national_id": nationalId,
    "dob":
        "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
    "grade": grade,
    "address": address,
    "faculty": faculty,
    "department": department,
    "city": city,
    "year": year,
    "phone": phone,
    "government": government,
    "gender": gender,
    "email_address": emailAddress,
    "image": image,
  };
}
