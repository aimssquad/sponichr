class EmployeeLeaveBalanceDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  EmployeeLeaveBalanceDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  EmployeeLeaveBalanceDataModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  int? leaveInHand;
  String? leaveTypeName;
  String? colorCode;

  Data({this.id, this.leaveInHand, this.leaveTypeName, this.colorCode});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leaveInHand = json['leave_in_hand'];
    leaveTypeName = json['leave_type_name'];
    colorCode = json['color_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['leave_in_hand'] = this.leaveInHand;
    data['leave_type_name'] = this.leaveTypeName;
    data['color_code'] = this.colorCode;
    return data;
  }
}
