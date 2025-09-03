class EmployeeHolidayListDataModel {
  int? status;
  int? flag;
  String? message;
  Data? data;
  int? totalLeave;

  EmployeeHolidayListDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  EmployeeHolidayListDataModel.fromJson(Map<String, dynamic> json) {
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
  List<DutyRoster>? dutyRoster;
  List<LeaveApplications>? leaveApplications;
  List<Holidays>? holidays;
  List<OffDays>? offDays;

  Data({this.dutyRoster, this.leaveApplications, this.holidays, this.offDays});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['duty_roster'] != null) {
      dutyRoster = <DutyRoster>[];
      json['duty_roster'].forEach((v) {
        dutyRoster!.add(new DutyRoster.fromJson(v));
      });
    }
    if (json['leave_applications'] != null) {
      leaveApplications = <LeaveApplications>[];
      json['leave_applications'].forEach((v) {
        leaveApplications!.add(new LeaveApplications.fromJson(v));
      });
    }
    if (json['holidays'] != null) {
      holidays = <Holidays>[];
      json['holidays'].forEach((v) {
        holidays!.add(new Holidays.fromJson(v));
      });
    }
    if (json['off_days'] != null) {
      offDays = <OffDays>[];
      json['off_days'].forEach((v) {
        offDays!.add(new OffDays.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.dutyRoster != null) {
      data['duty_roster'] = this.dutyRoster!.map((v) => v.toJson()).toList();
    }
    if (this.leaveApplications != null) {
      data['leave_applications'] =
          this.leaveApplications!.map((v) => v.toJson()).toList();
    }
    if (this.holidays != null) {
      data['holidays'] = this.holidays!.map((v) => v.toJson()).toList();
    }
    if (this.offDays != null) {
      data['off_days'] = this.offDays!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DutyRoster {
  int? id;
  String? department;
  String? shiftCode;
  String? employeeId;
  String? emid;
  String? designation;
  String? startDate;
  String? endDate;

  DutyRoster(
      {this.id,
        this.department,
        this.shiftCode,
        this.employeeId,
        this.emid,
        this.designation,
        this.startDate,
        this.endDate});

  DutyRoster.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    department = json['department'];
    shiftCode = json['shift_code'];
    employeeId = json['employee_id'];
    emid = json['emid'];
    designation = json['designation'];
    startDate = json['start_date'];
    endDate = json['end_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['department'] = this.department;
    data['shift_code'] = this.shiftCode;
    data['employee_id'] = this.employeeId;
    data['emid'] = this.emid;
    data['designation'] = this.designation;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    return data;
  }
}

class LeaveApplications {
  int? id;
  String? employeeId;
  String? employeeName;
  String? empReportingAuth;
  String? empLvSancAuth;
  String? dateOfApply;
  String? leaveType;
  String? halfCl;
  String? fromDate;
  String? toDate;
  int? noOfLeave;
  String? docImage;
  String? leaveCos;
  String? status;
  String? statusRemarks;
  String? updatedAt;
  String? createdAt;
  String? emid;
  String? colorCode;

  LeaveApplications(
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
        this.leaveCos,
        this.status,
        this.statusRemarks,
        this.updatedAt,
        this.createdAt,
        this.emid,
        this.colorCode});

  LeaveApplications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    employeeName = json['employee_name'];
    empReportingAuth = json['emp_reporting_auth'];
    empLvSancAuth = json['emp_lv_sanc_auth'];
    dateOfApply = json['date_of_apply'];
    leaveType = json['leave_type'];
    halfCl = json['half_cl'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    noOfLeave = json['no_of_leave'];
    docImage = json['doc_image'];
    leaveCos = json['leave_cos'];
    status = json['status'];
    statusRemarks = json['status_remarks'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    emid = json['emid'];
    colorCode = json['color_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_id'] = this.employeeId;
    data['employee_name'] = this.employeeName;
    data['emp_reporting_auth'] = this.empReportingAuth;
    data['emp_lv_sanc_auth'] = this.empLvSancAuth;
    data['date_of_apply'] = this.dateOfApply;
    data['leave_type'] = this.leaveType;
    data['half_cl'] = this.halfCl;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['no_of_leave'] = this.noOfLeave;
    data['doc_image'] = this.docImage;
    data['leave_cos'] = this.leaveCos;
    data['status'] = this.status;
    data['status_remarks'] = this.statusRemarks;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['emid'] = this.emid;
    data['color_code'] = this.colorCode;
    return data;
  }
}

class Holidays {
  String? name;
  int? id;
  String? years;
  String? fromDate;
  String? toDate;
  String? month;
  String? day;
  String? weekname;
  String? holidayDescripion;
  String? holidayType;
  String? updatedAt;
  String? createdAt;
  String? emid;

  Holidays(
      {this.name,
        this.id,
        this.years,
        this.fromDate,
        this.toDate,
        this.month,
        this.day,
        this.weekname,
        this.holidayDescripion,
        this.holidayType,
        this.updatedAt,
        this.createdAt,
        this.emid});

  Holidays.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['id'];
    years = json['years'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    month = json['month'];
    day = json['day'];
    weekname = json['weekname'];
    holidayDescripion = json['holiday_descripion'];
    holidayType = json['holiday_type'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    emid = json['emid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['id'] = this.id;
    data['years'] = this.years;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['month'] = this.month;
    data['day'] = this.day;
    data['weekname'] = this.weekname;
    data['holiday_descripion'] = this.holidayDescripion;
    data['holiday_type'] = this.holidayType;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['emid'] = this.emid;
    return data;
  }
}

class OffDays {
  int? id;
  String? department;
  String? shiftCode;
  String? emid;
  String? designation;
  String? sun;
  String? mon;
  String? tue;
  String? wed;
  String? thu;
  String? fri;
  String? sat;

  OffDays(
      {this.id,
        this.department,
        this.shiftCode,
        this.emid,
        this.designation,
        this.sun,
        this.mon,
        this.tue,
        this.wed,
        this.thu,
        this.fri,
        this.sat});

  OffDays.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    department = json['department'];
    shiftCode = json['shift_code'];
    emid = json['emid'];
    designation = json['designation'];
    sun = json['sun'];
    mon = json['mon'];
    tue = json['tue'];
    wed = json['wed'];
    thu = json['thu'];
    fri = json['fri'];
    sat = json['sat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['department'] = this.department;
    data['shift_code'] = this.shiftCode;
    data['emid'] = this.emid;
    data['designation'] = this.designation;
    data['sun'] = this.sun;
    data['mon'] = this.mon;
    data['tue'] = this.tue;
    data['wed'] = this.wed;
    data['thu'] = this.thu;
    data['fri'] = this.fri;
    data['sat'] = this.sat;
    return data;
  }
}
