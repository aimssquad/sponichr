class LeaveListDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  LeaveListDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  LeaveListDataModel.fromJson(Map<String, dynamic> json) {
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
  String? employeeId;
  String? employeeName;
  String? empReportingAuth;
  String? empLvSancAuth;
  String? dateOfApply;
  LeaveType? leaveType;
  String? halfCl;
  String? fromDate;
  String? toDate;
  int? noOfLeave;
  String? docImage;
  String? status;
  String? statusRemarks;
  String? updatedAt;
  String? createdAt;
  String? emid;

  Data(
      {this.id,
        this.employeeId,
        this.employeeName,
        this.empReportingAuth,
        this.empLvSancAuth,
        this.dateOfApply,
        this.leaveType,
        this.halfCl,
        this.fromDate,
        this.toDate,
        this.noOfLeave,
        this.docImage,
        this.status,
        this.statusRemarks,
        this.updatedAt,
        this.createdAt,
        this.emid});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    employeeName = json['employee_name'];
    empReportingAuth = json['emp_reporting_auth'];
    empLvSancAuth = json['emp_lv_sanc_auth'];
    dateOfApply = json['date_of_apply'];
    leaveType = json['leave_type'] != null
        ? new LeaveType.fromJson(json['leave_type'])
        : null;
    halfCl = json['half_cl'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    noOfLeave = json['no_of_leave'];
    docImage = json['doc_image'];
    status = json['status'];
    statusRemarks = json['status_remarks'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    emid = json['emid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_id'] = this.employeeId;
    data['employee_name'] = this.employeeName;
    data['emp_reporting_auth'] = this.empReportingAuth;
    data['emp_lv_sanc_auth'] = this.empLvSancAuth;
    data['date_of_apply'] = this.dateOfApply;
    if (this.leaveType != null) {
      data['leave_type'] = this.leaveType!.toJson();
    }
    data['half_cl'] = this.halfCl;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['no_of_leave'] = this.noOfLeave;
    data['doc_image'] = this.docImage;
    data['status'] = this.status;
    data['status_remarks'] = this.statusRemarks;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['emid'] = this.emid;
    return data;
  }
}

class LeaveType {
  int? id;
  String? leaveTypeName;
  String? alies;
  String? remarks;
  String? leaveTypeStatus;
  String? emid;

  LeaveType(
      {this.id,
        this.leaveTypeName,
        this.alies,
        this.remarks,
        this.leaveTypeStatus,
        this.emid});

  LeaveType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leaveTypeName = json['leave_type_name'];
    alies = json['alies'];
    remarks = json['remarks'];
    leaveTypeStatus = json['leave_type_status'];
    emid = json['emid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['leave_type_name'] = this.leaveTypeName;
    data['alies'] = this.alies;
    data['remarks'] = this.remarks;
    data['leave_type_status'] = this.leaveTypeStatus;
    data['emid'] = this.emid;
    return data;
  }
}
