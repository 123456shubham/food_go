class SendOtpRequest {
  String? mobile;
  String? role;

  SendOtpRequest({
    this.mobile,
    this.role,
  });

  SendOtpRequest copyWith({
    String? mobile,
    String? role,
  }) {
    return SendOtpRequest(
      mobile: mobile ?? this.mobile,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "mobile": mobile,
      "role": role,
    };
  }

  SendOtpRequest.fromJson(dynamic json) {
    mobile = json["mobile"];
    role = json["role"];
  }
}