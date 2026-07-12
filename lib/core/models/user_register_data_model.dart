class UserRegisterDataModel {
  const UserRegisterDataModel({
    required this.userName,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.arabicFirstName,
    required this.arabicLastName,
    required this.nationalId,
    required this.dateOfBirth,
    required this.grade,
    required this.section,
    required this.address,
    required this.faculty,
    required this.department,
    required this.city,
    required this.year,
    required this.phone,
    required this.government,
    required this.gender,
    required this.emailAddress,
    required this.parentFirstName,
    required this.parentLastName,
    required this.parentNationalId,
    required this.parentPhoneNumber,
    required this.parentGovernment,
    required this.parentCity,
    required this.parentJob,
    required this.parentJobLocation,
  });

  final String userName;
  final String password;
  final String firstName;
  final String lastName;
  final String arabicFirstName;
  final String arabicLastName;
  final int nationalId;
  final String dateOfBirth;
  final int grade;
  final int section;
  final String address;
  final String faculty;
  final String department;
  final String city;
  final String year;
  final int phone;
  final String government;
  final String gender;
  final String emailAddress;
  final String parentFirstName;
  final String parentLastName;
  final int parentNationalId;
  final String parentPhoneNumber;
  final String parentGovernment;
  final String parentCity;
  final String parentJob;
  final String parentJobLocation;

  Map<String, dynamic> toJson() {
    return {
      "uname": userName,
      "pass": password,
      "fname": firstName,
      "lname": lastName,
      "Afname": arabicFirstName,
      "Alname": arabicLastName,
      "national_id": nationalId,
      "dob": dateOfBirth,
      "grade": grade,
      "section": section,
      "address": address,
      "faculty": faculty,
      "department": department,
      "city": city,
      "year": year,
      "phone": phone,
      "government": government,
      "gender": gender,
      "email_address": emailAddress,
      "date_of_birth": dateOfBirth,
      "parent_fname": parentFirstName,
      "parent_lname": parentLastName,
      "parent_national_id": parentNationalId,
      "parent_phone_number": parentPhoneNumber,
      "parent_government": parentGovernment,
      "parent_city": parentCity,
      "parent_job": parentJob,
      "parent_job_location": parentJobLocation,
    };
  }

  factory UserRegisterDataModel.fromJson(Map<String, dynamic> json) {
    return UserRegisterDataModel(
      userName: json["uname"] as String? ?? "",
      password: json["pass"] as String? ?? "",
      firstName: json["fname"] as String? ?? "",
      lastName: json["lname"] as String? ?? "",
      arabicFirstName: json["Afname"] as String? ?? "",
      arabicLastName: json["Alname"] as String? ?? "",
      nationalId: json["national_id"] as int? ?? 0,
      dateOfBirth:
          json["date_of_birth"] as String? ?? json["dob"] as String? ?? "",
      grade: json["grade"] as int? ?? 0,
      section: json["section"] as int? ?? 0,
      address: json["address"] as String? ?? "",
      faculty: json["faculty"] as String? ?? "",
      department: json["department"] as String? ?? "",
      city: json["city"] as String? ?? "",
      year: json["year"] as String? ?? "",
      phone: json["phone"] as int? ?? 0,
      government: json["government"] as String? ?? "",
      gender: json["gender"] as String? ?? "",
      emailAddress: json["email_address"] as String? ?? "",
      parentFirstName: json["parent_fname"] as String? ?? "",
      parentLastName: json["parent_lname"] as String? ?? "",
      parentNationalId: json["parent_national_id"] as int? ?? 0,
      parentPhoneNumber: json["parent_phone_number"] as String? ?? "",
      parentGovernment: json["parent_government"] as String? ?? "",
      parentCity: json["parent_city"] as String? ?? "",
      parentJob: json["parent_job"] as String? ?? "",
      parentJobLocation: json["parent_job_location"] as String? ?? "",
    );
  }
}
