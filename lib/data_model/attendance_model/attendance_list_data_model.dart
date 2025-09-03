class AttendanceListDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  AttendanceListDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  AttendanceListDataModel.fromJson(Map<String, dynamic> json) {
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
  String? timeIn;
  String? timeOut;
  String? timeInLocation;
  String? timeOutLocation;
  String? timeInLatitude;
  String? timeInLongitude;
  String? timeOutLatitude;
  String? timeOutLongitude;
  String? dutyHours;
  String? breakHours;
  String? month;
  String? emid;
  String? deviceId;
  double? locationAccuracy;
  int? isLocationMocked;
  String? photoProof;
  String? punchType;
  String? punchStatus;
  String? remarks;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.employeeCode,
        this.employeeName,
        this.date,
        this.timeIn,
        this.timeOut,
        this.timeInLocation,
        this.timeOutLocation,
        this.timeInLatitude,
        this.timeInLongitude,
        this.timeOutLatitude,
        this.timeOutLongitude,
        this.dutyHours,
        this.breakHours,
        this.month,
        this.emid,
        this.deviceId,
        this.locationAccuracy,
        this.isLocationMocked,
        this.photoProof,
        this.punchType,
        this.punchStatus,
        this.remarks,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeCode = json['employee_code'];
    employeeName = json['employee_name'];
    date = json['date'];
    timeIn = json['time_in'];
    timeOut = json['time_out'];
    timeInLocation = json['time_in_location'];
    timeOutLocation = json['time_out_location'];
    timeInLatitude = json['time_in_latitude'];
    timeInLongitude = json['time_in_longitude'];
    timeOutLatitude = json['time_out_latitude'];
    timeOutLongitude = json['time_out_longitude'];
    dutyHours = json['duty_hours'];
    breakHours = json['break_hours'];
    month = json['month'];
    emid = json['emid'];
    deviceId = json['device_id'];
    locationAccuracy = json['location_accuracy'];
    isLocationMocked = json['is_location_mocked'];
    photoProof = json['photo_proof'];
    punchType = json['punch_type'];
    punchStatus = json['punch_status'];
    remarks = json['remarks'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_code'] = this.employeeCode;
    data['employee_name'] = this.employeeName;
    data['date'] = this.date;
    data['time_in'] = this.timeIn;
    data['time_out'] = this.timeOut;
    data['time_in_location'] = this.timeInLocation;
    data['time_out_location'] = this.timeOutLocation;
    data['time_in_latitude'] = this.timeInLatitude;
    data['time_in_longitude'] = this.timeInLongitude;
    data['time_out_latitude'] = this.timeOutLatitude;
    data['time_out_longitude'] = this.timeOutLongitude;
    data['duty_hours'] = this.dutyHours;
    data['break_hours'] = this.breakHours;
    data['month'] = this.month;
    data['emid'] = this.emid;
    data['device_id'] = this.deviceId;
    data['location_accuracy'] = this.locationAccuracy;
    data['is_location_mocked'] = this.isLocationMocked;
    data['photo_proof'] = this.photoProof;
    data['punch_type'] = this.punchType;
    data['punch_status'] = this.punchStatus;
    data['remarks'] = this.remarks;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
