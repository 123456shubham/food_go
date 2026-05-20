class User {
  num? id;
  String? fullName;
  String? mobile;
  dynamic email;
  String? address;
  dynamic profilePhoto;
  String? role;

  User({
    this.id, this.fullName, this.mobile, this.email, this.address, this.profilePhoto, this.role
  });

  User copyWith({
    num? id, String? fullName, String? mobile, dynamic email, String? address, dynamic profilePhoto, String? role
  }) =>
      User(id: id ?? this.id,
          fullName: fullName ?? this.fullName,
          mobile: mobile ?? this.mobile,
          email: email ?? this.email,
          address: address ?? this.address,
          profilePhoto: profilePhoto ?? this.profilePhoto,
          role: role ?? this.role);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["id"] = id;
    map["full_name"] = fullName;
    map["mobile"] = mobile;
    map["email"] = email;
    map["address"] = address;
    map["profile_photo"] = profilePhoto;
    map["role"] = role;
    return map;
  }

  User.fromJson(dynamic json) {
    id = json["id"];
    fullName = json["full_name"];
    mobile = json["mobile"];
    email = json["email"];
    address = json["address"];
    profilePhoto = json["profile_photo"];
    role = json["role"];
  }
}

class VerifyOtpResponse {
  bool? status;
  String? message;
  bool? isUser;
  bool? isProfileComplete;
  String? role;
  String? nextScreen;
  String? token;
  String? refresh;
  User? user;

  VerifyOtpResponse({
    this.status, this.message, this.isUser, this.isProfileComplete, this.role, this.nextScreen, this.token, this.refresh, this.user
  });

  VerifyOtpResponse copyWith({
    bool? status, String? message, bool? isUser, bool? isProfileComplete, String? role, String? nextScreen, String? token, String? refresh, User? user
  }) =>
      VerifyOtpResponse(status: status ?? this.status,
          message: message ?? this.message,
          isUser: isUser ?? this.isUser,
          isProfileComplete: isProfileComplete ?? this.isProfileComplete,
          role: role ?? this.role,
          nextScreen: nextScreen ?? this.nextScreen,
          token: token ?? this.token,
          refresh: refresh ?? this.refresh,
          user: user ?? this.user);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["status"] = status;
    map["message"] = message;
    map["is_user"] = isUser;
    map["is_profile_complete"] = isProfileComplete;
    map["role"] = role;
    map["next_screen"] = nextScreen;
    map["token"] = token;
    map["refresh"] = refresh;
    if (user != null) {
      map["user"] = user?.toJson();
    }
    return map;
  }

  VerifyOtpResponse.fromJson(dynamic json) {
    status = json["status"];
    message = json["message"];
    isUser = json["is_user"];
    isProfileComplete = json["is_profile_complete"];
    role = json["role"];
    nextScreen = json["next_screen"];
    token = json["token"];
    refresh = json["refresh"];
    user = json["user"] != null ? User.fromJson(json["user"]) : null;
  }
}