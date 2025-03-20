class UserDataModal {
  DateTime? serverDateTIme;
  String? message;
  String? token;
  UserData? userData;

  UserDataModal({this.message, this.token, this.userData});

  UserDataModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    userData = json['user'] != null
        ? UserData.fromJson(json['user'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['token'] = token;
    if (userData != null) {
      data['user'] = userData!.toJson();
    }
    return data;
  }
}

class UserData {
  String? sId;
  String? firstName;
  String? middleName;
  String? lastName;
  String? dateOfBirth;
  String? profilePicture;
  String? gender;
  String? schoolName;
  String? medium;
  String? className;
  String? registerBy;
  String? referralCode;
  String? email;
  int? mobile;
  String? addressLineOne;
  String? addressLineTwo;
  String? state;
  String? pinCode;
  String? district;
  String? taluka;
  bool? isActive;
  bool? isRegistered;
  bool? isDeleted;
  String? otp;
  String? createdDate;
  String? updatedDate;
  int? iV;
  String? password;
  bool? paidSyllabus;
  SmartSchoolCredentials? smartSchoolCredentials;
  int? cartCount;
  String? classId;
  String? hallTicketNumber;
  String? bharatSatExamDate;
  String? examStartTime;
  String? eHallTicketId;
  String? examEndTime;
  String? bharatSatExamId;
  bool? examAttempted;
  bool? examTimeOver;


  UserData(
      {this.sId,
        this.firstName,
        this.middleName,
        this.lastName,
        this.dateOfBirth,
        this.profilePicture,
        this.gender,
        this.schoolName,
        this.medium,
        this.className,
        this.registerBy,
        this.referralCode,
        this.email,
        this.mobile,
        this.addressLineOne,
        this.addressLineTwo,
        this.state,
        this.pinCode,
        this.district,
        this.taluka,
        this.isActive,
        this.isRegistered,
        this.isDeleted,
        this.paidSyllabus,
        this.otp,
        this.createdDate,
        this.updatedDate,

        this.cartCount,
        this.classId,
        this.hallTicketNumber,
        this.eHallTicketId,
        this.bharatSatExamDate,
        this.examStartTime,
        this.examEndTime,
        this.bharatSatExamId,
        this.examAttempted,
        this.examTimeOver,

        this.iV,
        this.smartSchoolCredentials,
        this.password
      });

  UserData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    dateOfBirth = json['dateOfBirth'];
    profilePicture = json['profilePicture'];
    gender = json['gender'];
    schoolName = json['schoolName'];
    medium = json['medium'];
    className = json['class_name'];
    registerBy = json['registerBy'];
    referralCode = json['referralCode'];
    email = json['email'];
    mobile = json['mobile'];
    addressLineOne = json['addressLineOne'];
    addressLineTwo = json['addressLineTwo'];
    pinCode = json['pinCode'];
    state = json['state'];
    district = json['district'];
    taluka = json['taluka'];
    isActive = json['is_active'];
    isRegistered = json['is_registered'];
    isDeleted = json['is_deleted'];
    paidSyllabus = json['paidSyllabus'];
    otp = json['otp'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    cartCount = json['cartCount'];
    classId = json['class_id'];
    hallTicketNumber = json['hallTicketNumber'];
    eHallTicketId = json['eHallTicketId'];
    bharatSatExamDate = json['bharatSatExamDate'];
    examStartTime = json['examStartTime'];
    examEndTime = json['examEndTime'];
    bharatSatExamId = json['bharatSatExamId'];
    examAttempted = json['examAttempted'];
    examTimeOver = json['examTimeOver'];
    iV = json['__v'];
    password = json['password'];
    smartSchoolCredentials = json['smartSchoolCredentials'] != null
        ? SmartSchoolCredentials.fromJson(json['smartSchoolCredentials'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['firstName'] = firstName;
    data['middleName'] = middleName;
    data['lastName'] = lastName;
    data['dateOfBirth'] = dateOfBirth;
    data['profilePicture'] = profilePicture;
    data['gender'] = gender;
    data['schoolName'] = schoolName;
    data['medium'] = medium;
    data['class_name'] = className;
    data['registerBy'] = registerBy;
    data['referralCode'] = referralCode;
    data['email'] = email;
    data['mobile'] = mobile;
    data['addressLineOne'] = addressLineOne;
    data['addressLineTwo'] = addressLineTwo;
    data['pinCode'] = pinCode;
    data['state'] = state;
    data['district'] = district;
    data['taluka'] = taluka;
    data['is_active'] = isActive;
    data['is_registered'] = isRegistered;
    data['is_deleted'] = isDeleted;
    data['paidSyllabus'] = paidSyllabus;
    data['otp'] = otp;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['cartCount'] = cartCount;
     data['class_id'] = classId;
     data['hallTicketNumber'] = hallTicketNumber;
     data['eHallTicketId'] = eHallTicketId;
    data['bharatSatExamDate'] = bharatSatExamDate;
    data['examStartTime'] = examStartTime;
    data['examEndTime'] = examEndTime;
    data['bharatSatExamId'] = bharatSatExamId;
    data['examAttempted'] = examAttempted;
    data['examTimeOver'] = examTimeOver;
    data['__v'] = iV;
    data['password'] = password;
    if (smartSchoolCredentials != null) {
      data['smartSchoolCredentials'] = smartSchoolCredentials!.toJson();
    }
    return data;
  }
}

class SmartSchoolCredentials {
  String? username;
  String? password;

  SmartSchoolCredentials({this.username, this.password});

  SmartSchoolCredentials.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['username'] = username;
    data['password'] = password;
    return data;
  }
}
