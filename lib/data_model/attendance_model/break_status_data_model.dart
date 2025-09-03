class BreakStatusCheckDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  BreakStatusCheckDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  BreakStatusCheckDataModel.fromJson(Map<String, dynamic> json) {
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
  String? employeeCode;
  String? employeeName;
  String? date;
  String? breakTimeStart;
  String? breakTimeEnd;
  String? breakTimeInLocation;
  String? breakTimeOutLocation;
  String? breakTimeInLatitude;
  String? breakTimeInLongitude;
  String? breakTimeOutLatitude;
  String? breakTimeOutLongitude;
  String? totalBreakTime;
  String? breakMonth;
  String? emid;
  String? breakDeviceId;
  String? punchType;
  String? punchStatus;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.employeeCode,
        this.employeeName,
        this.date,
        this.breakTimeStart,
        this.breakTimeEnd,
        this.breakTimeInLocation,
        this.breakTimeOutLocation,
        this.breakTimeInLatitude,
        this.breakTimeInLongitude,
        this.breakTimeOutLatitude,
        this.breakTimeOutLongitude,
        this.totalBreakTime,
        this.breakMonth,
        this.emid,
        this.breakDeviceId,
        this.punchType,
        this.punchStatus,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeCode = json['employee_code'];
    employeeName = json['employee_name'];
    date = json['date'];
    breakTimeStart = json['break_time_start'];
    breakTimeEnd = json['break_time_end'];
    breakTimeInLocation = json['break_time_in_location'];
    breakTimeOutLocation = json['break_time_out_location'];
    breakTimeInLatitude = json['break_time_in_latitude'];
    breakTimeInLongitude = json['break_time_in_longitude'];
    breakTimeOutLatitude = json['break_time_out_latitude'];
    breakTimeOutLongitude = json['break_time_out_longitude'];
    totalBreakTime = json['total_break_time'];
    breakMonth = json['break_month'];
    emid = json['emid'];
    breakDeviceId = json['break_device_id'];
    punchType = json['punch_type'];
    punchStatus = json['punch_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_code'] = this.employeeCode;
    data['employee_name'] = this.employeeName;
    data['date'] = this.date;
    data['break_time_start'] = this.breakTimeStart;
    data['break_time_end'] = this.breakTimeEnd;
    data['break_time_in_location'] = this.breakTimeInLocation;
    data['break_time_out_location'] = this.breakTimeOutLocation;
    data['break_time_in_latitude'] = this.breakTimeInLatitude;
    data['break_time_in_longitude'] = this.breakTimeInLongitude;
    data['break_time_out_latitude'] = this.breakTimeOutLatitude;
    data['break_time_out_longitude'] = this.breakTimeOutLongitude;
    data['total_break_time'] = this.totalBreakTime;
    data['break_month'] = this.breakMonth;
    data['emid'] = this.emid;
    data['break_device_id'] = this.breakDeviceId;
    data['punch_type'] = this.punchType;
    data['punch_status'] = this.punchStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
