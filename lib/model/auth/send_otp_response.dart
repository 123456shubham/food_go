class SendOtpResponse {
  bool? status;
  bool? isUser;
  String? message;
  String? otp;

  SendOtpResponse({
    this.status, this.isUser, this.message, this.otp
  });

  SendOtpResponse copyWith({
    bool? status, bool? isUser, String? message, String? otp
  }) =>
      SendOtpResponse(status: status ?? this.status,
          isUser: isUser ?? this.isUser,
          message: message ?? this.message,
          otp: otp ?? this.otp);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["status"] = status;
    map["is_user"] = isUser;
    map["message"] = message;
    map["otp"] = otp;
    return map;
  }

  SendOtpResponse.fromJson(dynamic json) {
    status = json["status"];
    isUser = json["is_user"];
    message = json["message"];
    otp = json["otp"];
  }
}