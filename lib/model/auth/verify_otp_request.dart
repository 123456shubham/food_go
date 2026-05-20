class VerifyOtpRequest {
  String? mobile;
  String? otp;

  VerifyOtpRequest({
    this.mobile, this.otp
  });

  VerifyOtpRequest copyWith({
    String? mobile, String? otp
  }) => VerifyOtpRequest(mobile: mobile ?? this.mobile, otp: otp ?? this.otp);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["mobile"] = mobile;
    map["otp"] = otp;
    return map;
  }

  VerifyOtpRequest.fromJson(dynamic json) {
    mobile = json["mobile"];
    otp = json["otp"];
  }
}