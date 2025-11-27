// ignore_for_file: unnecessary_new, prefer_collection_literals

class ResponseModel {
  int? status;
  String? message;

  ResponseModel({this.status, this.message});

  ResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}
