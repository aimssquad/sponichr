class EmployeeEmailListDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  EmployeeEmailListDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  EmployeeEmailListDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    flag = json['flag'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalLeave = json['total_leave'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['flag'] = this.flag;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total_leave'] = this.totalLeave;
    return data;
  }
}

class Data {
  String? employeeId;
  String? name;
  String? email;

  Data({this.employeeId, this.name, this.email});

  Data.fromJson(Map<String, dynamic> json) {
    employeeId = json['employee_id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employee_id'] = this.employeeId;
    data['name'] = this.name;
    data['email'] = this.email;
    return data;
  }
}
