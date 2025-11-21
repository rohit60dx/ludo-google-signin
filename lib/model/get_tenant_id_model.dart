class GetTenantIdModel {
  Result? result;
 

  GetTenantIdModel(
      {this.result,
      });

  GetTenantIdModel.fromJson(Map<String, dynamic> json) {
    result =
        json['result'] != null ? new Result.fromJson(json['result']) : null;
   
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.result != null) {
      data['result'] = this.result!.toJson();
    }
    return data;
  }
}

class Result {
  int? state;
  int? tenantId;

  Result({this.state, this.tenantId});

  Result.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    tenantId = json['tenantId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['tenantId'] = this.tenantId;
    return data;
  }
}
