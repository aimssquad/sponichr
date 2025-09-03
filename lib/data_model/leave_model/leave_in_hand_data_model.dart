class LeaveInHandDataModel {
  int? status;
  int? flag;
  String? message;
  Data? data;
  int? totalLeave;

  LeaveInHandDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  LeaveInHandDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    flag = json['flag'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    totalLeave = json['total_leave'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['flag'] = this.flag;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['total_leave'] = this.totalLeave;
    return data;
  }
}

class Data {
  int? leaveInHand;

  Data({this.leaveInHand});

  Data.fromJson(Map<String, dynamic> json) {
    leaveInHand = json['leave_in_hand'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leave_in_hand'] = this.leaveInHand;
    return data;
  }
}
