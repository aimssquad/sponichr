class LeaveTypeDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  LeaveTypeDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  LeaveTypeDataModel.fromJson(Map<String, dynamic> json) {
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
  String? leaveTypeName;
  String? alies;
  String? remarks;
  String? leaveTypeStatus;
  String? emid;
  int? lvAllocId;
  String? monthYr;

  Data(
      {this.id,
        this.leaveTypeName,
        this.alies,
        this.remarks,
        this.leaveTypeStatus,
        this.emid,
        this.lvAllocId,
        this.monthYr});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leaveTypeName = json['leave_type_name'];
    alies = json['alies'];
    remarks = json['remarks'];
    leaveTypeStatus = json['leave_type_status'];
    emid = json['emid'];
    lvAllocId = json['lv_alloc_id'];
    monthYr = json['month_yr'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['leave_type_name'] = this.leaveTypeName;
    data['alies'] = this.alies;
    data['remarks'] = this.remarks;
    data['leave_type_status'] = this.leaveTypeStatus;
    data['emid'] = this.emid;
    data['lv_alloc_id'] = this.lvAllocId;
    data['month_yr'] = this.monthYr;
    return data;
  }
}
