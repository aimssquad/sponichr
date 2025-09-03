class EmployeeBirthdayDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;
  int? totalLeave;

  EmployeeBirthdayDataModel(
      {this.status, this.flag, this.message, this.data, this.totalLeave});

  EmployeeBirthdayDataModel.fromJson(Map<String, dynamic> json) {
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
  String? empFname;
  String? empMname;
  String? empLname;
  String? empDepartment;
  String? empDesignation;
  String? empDoj;
  String? empDob;
  String? empImage;
  String? emid;
  String? empPsPhone;

  Data(
      {this.empFname,
        this.empMname,
        this.empLname,
        this.empDepartment,
        this.empDesignation,
        this.empDoj,
        this.empDob,
        this.empImage,
        this.emid,
        this.empPsPhone});

  Data.fromJson(Map<String, dynamic> json) {
    empFname = json['emp_fname'];
    empMname = json['emp_mname'];
    empLname = json['emp_lname'];
    empDepartment = json['emp_department'];
    empDesignation = json['emp_designation'];
    empDoj = json['emp_doj'];
    empDob = json['emp_dob'];
    empImage = json['emp_image'];
    emid = json['emid'];
    empPsPhone = json['emp_ps_phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['emp_fname'] = this.empFname;
    data['emp_mname'] = this.empMname;
    data['emp_lname'] = this.empLname;
    data['emp_department'] = this.empDepartment;
    data['emp_designation'] = this.empDesignation;
    data['emp_doj'] = this.empDoj;
    data['emp_dob'] = this.empDob;
    data['emp_image'] = this.empImage;
    data['emid'] = this.emid;
    data['emp_ps_phone'] = this.empPsPhone;
    return data;
  }
}
