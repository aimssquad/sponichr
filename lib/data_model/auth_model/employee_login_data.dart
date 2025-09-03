import 'package:flutter/foundation.dart';

class EmployeeLoginDataModel {
  int? status;
  int? flag;
  String? message;
  List<dynamic>? todayLogin;
  Data? data;
  String? imagePath;
  String? token;
  int? userPrimaryId;

  EmployeeLoginDataModel(
      {this.status,
        this.flag,
        this.message,
        this.todayLogin,
        this.data,
        this.imagePath,
        this.token,
        this.userPrimaryId});

  EmployeeLoginDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    flag = json['flag'];
    message = json['message'];
    if (json['todayLogin'] != null) {
      todayLogin = <dynamic>[];
      json['todayLogin'].forEach((v) {
        todayLogin!.add(v.fromJson(v));
      });
    }
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    imagePath = json['imagePath'];
    token = json['token'];
    userPrimaryId = json['userPrimaryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['flag'] = this.flag;
    data['message'] = this.message;
    if (this.todayLogin != null) {
      data['todayLogin'] = this.todayLogin!.map((v) => v.toJson()).toList();
    }
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['imagePath'] = this.imagePath;
    data['token'] = this.token;
    data['userPrimaryId'] = this.userPrimaryId;
    return data;
  }
}

class Data {
  int? id;
  String? employeeId;
  String? name;
  String? email;
  String? userType;
  String? password;
  String? rememberToken;
  String? status;
  String? updatedAt;
  String? createdAt;
  String? emid;
  String? deviceType;
  String? deviceToken;
  String? otp;
  String? empCode;
  String? empFname;
  String? empMname;
  String? empLname;
  String? empFatherName;
  String? empPresentCityClass;
  String? empResidentialDistance;
  String? empHomeTown;
  String? empNearestRailway;
  String? empCaste;
  String? empSubCaste;
  String? empReligion;
  String? empSpouseWorkingStatus;
  String? empGovernment;
  String? empSpouseQuarter;
  String? empBranch;
  String? empDepartment;
  String? empDesignation;
  String? empReportingAuth;
  String? empLvSancAuth;
  String? empEligiblePromotion;
  String? empDob;
  String? empDoj;
  String? empRetirementDate;
  String? empNextIncreamentDate;
  String? empStatus;
  String? empShiftGroup;
  String? empFromDate;
  String? empTillDate;
  String? empViiiQualification;
  String? empViiiDicipline;
  String? empViiiInstName;
  String? empViiiBoardName;
  String? empViiiPassYear;
  String? empViiiPercentage;
  String? empViiiRank;
  String? empXQualification;
  String? empXDicipline;
  String? empXInstituteName;
  String? empXBoardName;
  String? empXPassYear;
  String? empXPercentage;
  String? empXRank;
  String? empXiiQualification;
  String? empXiiDicipline;
  String? empXiiInstituteName;
  String? empXiiBoardName;
  String? empXiiPassYear;
  String? empXiiPercentage;
  String? empXiiRank;
  String? empGraduateQualification;
  String? empGraduateDicipline;
  String? empGraduateInstituteName;
  String? empGraduateBoardName;
  String? empGraduatePassYear;
  String? empGraduatePercentage;
  String? empGraduateRank;
  String? empPgraduateQualification;
  String? empPgraduateDicipline;
  String? empPgraduateInstituteName;
  String? empPgraduateBoardName;
  String? empPgraduatePassYear;
  String? empPgraduatePercentage;
  String? empPgraduateRank;
  String? empOtherQualification;
  String? empOtherDicipline;
  String? empOtherInstName;
  String? empOtherBoardName;
  String? empOtherPassYear;
  String? empOtherPercentage;
  String? empOtherRank;
  String? nomineeNameOne;
  String? nomineeRelationshipOne;
  String? empNominationShareOne;
  String? empNominationShareTwo;
  String? empNominationShareThree;
  String? empNominationShareFour;
  String? nomineeDobOne;
  String? nomineeNameTwo;
  String? nomineeRelationshipTwo;
  String? nomineeDobTwo;
  String? empNominationNameThree;
  String? empNominationRelationThree;
  String? empNominationDobThree;
  String? empNominationNameFour;
  String? empNominationRelationFour;
  String? empNominationDobFour;
  String? empBloodGrp;
  String? empEyeSightLeft;
  String? empEyeSightRight;
  String? empFamilyPlanStatus;
  String? empFamilyPlanDate;
  String? empHeight;
  String? empWeight;
  String? empIdentificationMarkOne;
  String? empIdentificationMarkTwo;
  String? empPhysicalStatus;
  String? empPrStreetNo;
  String? empPrCity;
  String? empPrState;
  String? empPrCountry;
  String? empPrPincode;
  String? empPrMobile;
  String? empPerPostOffice;
  String? empPerVillage;
  String? empPerDist;
  String? empPerPolicestation;
  String? empPsStreetNo;
  String? empPsCity;
  String? empPsState;
  String? empPsCountry;
  String? empPsPincode;
  String? empPsPhone;
  String? empPsMobile;
  String? empPsEmail;
  String? empPsVillage;
  String? empPsPostOffice;
  String? empPsDist;
  String? empPsPolicestation;
  String? empGrade;
  String? empGroupName;
  String? empPayScale;
  String? empPensionNo;
  String? empPayType;
  String? empPassportNo;
  String? empTimeOfficeCode;
  String? empPfNo;
  String? empPanNo;
  String? empPaymentType;
  String? empBankName;
  String? bankBranchId;
  String? empSortCode;
  String? empAccountNo;
  String? empAadharNo;
  String? empImage;
  String? nomineeRelationshipAddressTwo;
  String? nomineeRelationshipAddress;
  String? commutedStatus;
  String? commutedValue;
  String? maritalStatus;
  String? maritalDate;
  String? spouseName;
  String? spouseContact;
  String? mothersName;
  String? emContact;
  String? empResidentialAddress;
  String? empAddress;
  String? empGender;
  String? nationality;
  String? dateConfirm;
  String? startDate;
  String? endDate;
  String? fte;
  String? jobLoc;
  String? niNo;
  String? emName;
  String? emRelation;
  String? emEmail;
  String? emPhone;
  String? emAddress;
  String? natId;
  String? placeIss;
  String? issDate;
  String? expDate;
  String? passNation;
  String? countryResidence;
  String? countryBirth;
  String? placeBirth;
  String? passDocNo;
  String? passNat;
  String? issueBy;
  String? pasIssDate;
  String? passExpDate;
  String? passReviewDate;
  String? eliStatus;
  String? passDocu;
  String? curPass;
  String? remarks;
  String? visaDocNo;
  String? visaNat;
  String? visaIssue;
  String? visaIssueDate;
  String? visaExpDate;
  String? visaReviewDate;
  String? visaEliStatus;
  String? visaUploadDoc;
  String? visaCur;
  String? visaRemarks;
  String? driveDoc;
  String? licenNum;
  String? linExpDate;
  String? currency;
  String? minWork;
  String? minRate;
  String? daily;
  String? taxEmp;
  String? taxRef;
  String? taxPer;
  String? prAddProof;
  String? psAddProof;
  String? disRemarks;
  String? criRemarks;
  String? criminal;
  String? titleofLicense;
  String? cfLicenseNumber;
  String? cfStartDate;
  String? cfEndDate;
  String? verifyStatus;
  String? wedgesPaymode;
  String? relationOthers;
  String? eussRefNo;
  String? eussNation;
  String? eussIssueDate;
  String? eussExpDate;
  String? eussReviewDate;
  String? eussUploadDoc;
  String? eussCur;
  String? eussRemarks;
  String? natIdNo;
  String? natNation;
  String? natCountryRes;
  String? natIssueDate;
  String? natExpDate;
  String? natReviewDate;
  String? natUploadDoc;
  String? natCur;
  String? natRemarks;
  String? visabackDoc;
  String? dbsRefNo;
  String? dbsNation;
  String? dbsIssueDate;
  String? dbsExpDate;
  String? dbsReviewDate;
  String? dbsUploadDoc;
  String? dbsCur;
  String? dbsRemarks;
  String? dbsType;

  Data(
      {this.id,
        this.employeeId,
        this.name,
        this.email,
        this.userType,
        this.password,
        this.rememberToken,
        this.status,
        this.updatedAt,
        this.createdAt,
        this.emid,
        this.deviceType,
        this.deviceToken,
        this.otp,
        this.empCode,
        this.empFname,
        this.empMname,
        this.empLname,
        this.empFatherName,
        this.empPresentCityClass,
        this.empResidentialDistance,
        this.empHomeTown,
        this.empNearestRailway,
        this.empCaste,
        this.empSubCaste,
        this.empReligion,
        this.empSpouseWorkingStatus,
        this.empGovernment,
        this.empSpouseQuarter,
        this.empBranch,
        this.empDepartment,
        this.empDesignation,
        this.empReportingAuth,
        this.empLvSancAuth,
        this.empEligiblePromotion,
        this.empDob,
        this.empDoj,
        this.empRetirementDate,
        this.empNextIncreamentDate,
        this.empStatus,
        this.empShiftGroup,
        this.empFromDate,
        this.empTillDate,
        this.empViiiQualification,
        this.empViiiDicipline,
        this.empViiiInstName,
        this.empViiiBoardName,
        this.empViiiPassYear,
        this.empViiiPercentage,
        this.empViiiRank,
        this.empXQualification,
        this.empXDicipline,
        this.empXInstituteName,
        this.empXBoardName,
        this.empXPassYear,
        this.empXPercentage,
        this.empXRank,
        this.empXiiQualification,
        this.empXiiDicipline,
        this.empXiiInstituteName,
        this.empXiiBoardName,
        this.empXiiPassYear,
        this.empXiiPercentage,
        this.empXiiRank,
        this.empGraduateQualification,
        this.empGraduateDicipline,
        this.empGraduateInstituteName,
        this.empGraduateBoardName,
        this.empGraduatePassYear,
        this.empGraduatePercentage,
        this.empGraduateRank,
        this.empPgraduateQualification,
        this.empPgraduateDicipline,
        this.empPgraduateInstituteName,
        this.empPgraduateBoardName,
        this.empPgraduatePassYear,
        this.empPgraduatePercentage,
        this.empPgraduateRank,
        this.empOtherQualification,
        this.empOtherDicipline,
        this.empOtherInstName,
        this.empOtherBoardName,
        this.empOtherPassYear,
        this.empOtherPercentage,
        this.empOtherRank,
        this.nomineeNameOne,
        this.nomineeRelationshipOne,
        this.empNominationShareOne,
        this.empNominationShareTwo,
        this.empNominationShareThree,
        this.empNominationShareFour,
        this.nomineeDobOne,
        this.nomineeNameTwo,
        this.nomineeRelationshipTwo,
        this.nomineeDobTwo,
        this.empNominationNameThree,
        this.empNominationRelationThree,
        this.empNominationDobThree,
        this.empNominationNameFour,
        this.empNominationRelationFour,
        this.empNominationDobFour,
        this.empBloodGrp,
        this.empEyeSightLeft,
        this.empEyeSightRight,
        this.empFamilyPlanStatus,
        this.empFamilyPlanDate,
        this.empHeight,
        this.empWeight,
        this.empIdentificationMarkOne,
        this.empIdentificationMarkTwo,
        this.empPhysicalStatus,
        this.empPrStreetNo,
        this.empPrCity,
        this.empPrState,
        this.empPrCountry,
        this.empPrPincode,
        this.empPrMobile,
        this.empPerPostOffice,
        this.empPerVillage,
        this.empPerDist,
        this.empPerPolicestation,
        this.empPsStreetNo,
        this.empPsCity,
        this.empPsState,
        this.empPsCountry,
        this.empPsPincode,
        this.empPsPhone,
        this.empPsMobile,
        this.empPsEmail,
        this.empPsVillage,
        this.empPsPostOffice,
        this.empPsDist,
        this.empPsPolicestation,
        this.empGrade,
        this.empGroupName,
        this.empPayScale,
        this.empPensionNo,
        this.empPayType,
        this.empPassportNo,
        this.empTimeOfficeCode,
        this.empPfNo,
        this.empPanNo,
        this.empPaymentType,
        this.empBankName,
        this.bankBranchId,
        this.empSortCode,
        this.empAccountNo,
        this.empAadharNo,
        this.empImage,
        this.nomineeRelationshipAddressTwo,
        this.nomineeRelationshipAddress,
        this.commutedStatus,
        this.commutedValue,
        this.maritalStatus,
        this.maritalDate,
        this.spouseName,
        this.spouseContact,
        this.mothersName,
        this.emContact,
        this.empResidentialAddress,
        this.empAddress,
        this.empGender,
        this.nationality,
        this.dateConfirm,
        this.startDate,
        this.endDate,
        this.fte,
        this.jobLoc,
        this.niNo,
        this.emName,
        this.emRelation,
        this.emEmail,
        this.emPhone,
        this.emAddress,
        this.natId,
        this.placeIss,
        this.issDate,
        this.expDate,
        this.passNation,
        this.countryResidence,
        this.countryBirth,
        this.placeBirth,
        this.passDocNo,
        this.passNat,
        this.issueBy,
        this.pasIssDate,
        this.passExpDate,
        this.passReviewDate,
        this.eliStatus,
        this.passDocu,
        this.curPass,
        this.remarks,
        this.visaDocNo,
        this.visaNat,
        this.visaIssue,
        this.visaIssueDate,
        this.visaExpDate,
        this.visaReviewDate,
        this.visaEliStatus,
        this.visaUploadDoc,
        this.visaCur,
        this.visaRemarks,
        this.driveDoc,
        this.licenNum,
        this.linExpDate,
        this.currency,
        this.minWork,
        this.minRate,
        this.daily,
        this.taxEmp,
        this.taxRef,
        this.taxPer,
        this.prAddProof,
        this.psAddProof,
        this.disRemarks,
        this.criRemarks,
        this.criminal,
        this.titleofLicense,
        this.cfLicenseNumber,
        this.cfStartDate,
        this.cfEndDate,
        this.verifyStatus,
        this.wedgesPaymode,
        this.relationOthers,
        this.eussRefNo,
        this.eussNation,
        this.eussIssueDate,
        this.eussExpDate,
        this.eussReviewDate,
        this.eussUploadDoc,
        this.eussCur,
        this.eussRemarks,
        this.natIdNo,
        this.natNation,
        this.natCountryRes,
        this.natIssueDate,
        this.natExpDate,
        this.natReviewDate,
        this.natUploadDoc,
        this.natCur,
        this.natRemarks,
        this.visabackDoc,
        this.dbsRefNo,
        this.dbsNation,
        this.dbsIssueDate,
        this.dbsExpDate,
        this.dbsReviewDate,
        this.dbsUploadDoc,
        this.dbsCur,
        this.dbsRemarks,
        this.dbsType});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    name = json['name'];
    email = json['email'];
    userType = json['user_type'];
    password = json['password'];
    rememberToken = json['remember_token'];
    status = json['status'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    emid = json['emid'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    otp = json['otp'];
    empCode = json['emp_code'];
    empFname = json['emp_fname'];
    empMname = json['emp_mname'];
    empLname = json['emp_lname'];
    empFatherName = json['emp_father_name'];
    empPresentCityClass = json['emp_present_city_class'];
    empResidentialDistance = json['emp_residential_distance'];
    empHomeTown = json['emp_home_town'];
    empNearestRailway = json['emp_nearest_railway'];
    empCaste = json['emp_caste'];
    empSubCaste = json['emp_sub_caste'];
    empReligion = json['emp_religion'];
    empSpouseWorkingStatus = json['emp_spouse_working_status'];
    empGovernment = json['emp_government'];
    empSpouseQuarter = json['emp_spouse_quarter'];
    empBranch = json['emp_branch'];
    empDepartment = json['emp_department'];
    empDesignation = json['emp_designation'];
    empReportingAuth = json['emp_reporting_auth'];
    empLvSancAuth = json['emp_lv_sanc_auth'];
    empEligiblePromotion = json['emp_eligible_promotion'];
    empDob = json['emp_dob'];
    empDoj = json['emp_doj'];
    empRetirementDate = json['emp_retirement_date'];
    empNextIncreamentDate = json['emp_next_increament_date'];
    empStatus = json['emp_status'];
    empShiftGroup = json['emp_shift_group'];
    empFromDate = json['emp_from_date'];
    empTillDate = json['emp_till_date'];
    empViiiQualification = json['emp_viii_qualification'];
    empViiiDicipline = json['emp_viii_dicipline'];
    empViiiInstName = json['emp_viii_inst_name'];
    empViiiBoardName = json['emp_viii_board_name'];
    empViiiPassYear = json['emp_viii_pass_year'];
    empViiiPercentage = json['emp_viii_percentage'];
    empViiiRank = json['emp_viii_rank'];
    empXQualification = json['emp_x_qualification'];
    empXDicipline = json['emp_x_dicipline'];
    empXInstituteName = json['emp_x_institute_name'];
    empXBoardName = json['emp_x_board_name'];
    empXPassYear = json['emp_x_pass_year'];
    empXPercentage = json['emp_x_percentage'];
    empXRank = json['emp_x_rank'];
    empXiiQualification = json['emp_xii_qualification'];
    empXiiDicipline = json['emp_xii_dicipline'];
    empXiiInstituteName = json['emp_xii_institute_name'];
    empXiiBoardName = json['emp_xii_board_name'];
    empXiiPassYear = json['emp_xii_pass_year'];
    empXiiPercentage = json['emp_xii_percentage'];
    empXiiRank = json['emp_xii_rank'];
    empGraduateQualification = json['emp_graduate_qualification'];
    empGraduateDicipline = json['emp_graduate_dicipline'];
    empGraduateInstituteName = json['emp_graduate_institute_name'];
    empGraduateBoardName = json['emp_graduate_board_name'];
    empGraduatePassYear = json['emp_graduate_pass_year'];
    empGraduatePercentage = json['emp_graduate_percentage'];
    empGraduateRank = json['emp_graduate_rank'];
    empPgraduateQualification = json['emp_pgraduate_qualification'];
    empPgraduateDicipline = json['emp_pgraduate_dicipline'];
    empPgraduateInstituteName = json['emp_pgraduate_institute_name'];
    empPgraduateBoardName = json['emp_pgraduate_board_name'];
    empPgraduatePassYear = json['emp_pgraduate_pass_year'];
    empPgraduatePercentage = json['emp_pgraduate_percentage'];
    empPgraduateRank = json['emp_pgraduate_rank'];
    empOtherQualification = json['emp_other_qualification'];
    empOtherDicipline = json['emp_other_dicipline'];
    empOtherInstName = json['emp_other_inst_name'];
    empOtherBoardName = json['emp_other_board_name'];
    empOtherPassYear = json['emp_other_pass_year'];
    empOtherPercentage = json['emp_other_percentage'];
    empOtherRank = json['emp_other_rank'];
    nomineeNameOne = json['nominee_name_one'];
    nomineeRelationshipOne = json['nominee_relationship_one'];
    empNominationShareOne = json['emp_nomination_share_one'];
    empNominationShareTwo = json['emp_nomination_share_two'];
    empNominationShareThree = json['emp_nomination_share_three'];
    empNominationShareFour = json['emp_nomination_share_four'];
    nomineeDobOne = json['nominee_dob_one'];
    nomineeNameTwo = json['nominee_name_two'];
    nomineeRelationshipTwo = json['nominee_relationship_two'];
    nomineeDobTwo = json['nominee_dob_two'];
    empNominationNameThree = json['emp_nomination_name_three'];
    empNominationRelationThree = json['emp_nomination_relation_three'];
    empNominationDobThree = json['emp_nomination_dob_three'];
    empNominationNameFour = json['emp_nomination_name_four'];
    empNominationRelationFour = json['emp_nomination_relation_four'];
    empNominationDobFour = json['emp_nomination_dob_four'];
    empBloodGrp = json['emp_blood_grp'];
    empEyeSightLeft = json['emp_eye_sight_left'];
    empEyeSightRight = json['emp_eye_sight_right'];
    empFamilyPlanStatus = json['emp_family_plan_status'];
    empFamilyPlanDate = json['emp_family_plan_date'];
    empHeight = json['emp_height'];
    empWeight = json['emp_weight'];
    empIdentificationMarkOne = json['emp_identification_mark_one'];
    empIdentificationMarkTwo = json['emp_identification_mark_two'];
    empPhysicalStatus = json['emp_physical_status'];
    empPrStreetNo = json['emp_pr_street_no'];
    empPrCity = json['emp_pr_city'];
    empPrState = json['emp_pr_state'];
    empPrCountry = json['emp_pr_country'];
    empPrPincode = json['emp_pr_pincode'];
    empPrMobile = json['emp_pr_mobile'];
    empPerPostOffice = json['emp_per_post_office'];
    empPerVillage = json['emp_per_village'];
    empPerDist = json['emp_per_dist'];
    empPerPolicestation = json['emp_per_policestation'];
    empPsStreetNo = json['emp_ps_street_no'];
    empPsCity = json['emp_ps_city'];
    empPsState = json['emp_ps_state'];
    empPsCountry = json['emp_ps_country'];
    empPsPincode = json['emp_ps_pincode'];
    empPsPhone = json['emp_ps_phone'];
    empPsMobile = json['emp_ps_mobile'];
    empPsEmail = json['emp_ps_email'];
    empPsVillage = json['emp_ps_village'];
    empPsPostOffice = json['emp_ps_post_office'];
    empPsDist = json['emp_ps_dist'];
    empPsPolicestation = json['emp_ps_policestation'];
    empGrade = json['emp_grade'];
    empGroupName = json['emp_group_name'];
    empPayScale = json['emp_pay_scale'];
    empPensionNo = json['emp_pension_no'];
    empPayType = json['emp_pay_type'];
    empPassportNo = json['emp_passport_no'];
    empTimeOfficeCode = json['emp_time_office_code'];
    empPfNo = json['emp_pf_no'];
    empPanNo = json['emp_pan_no'];
    empPaymentType = json['emp_payment_type'];
    empBankName = json['emp_bank_name'];
    bankBranchId = json['bank_branch_id'];
    empSortCode = json['emp_sort_code'];
    empAccountNo = json['emp_account_no'];
    empAadharNo = json['emp_aadhar_no'];
    empImage = json['emp_image'];
    nomineeRelationshipAddressTwo = json['nominee_relationship_address_two'];
    nomineeRelationshipAddress = json['nominee_relationship_address'];
    commutedStatus = json['commuted_status'];
    commutedValue = json['commuted_value'];
    maritalStatus = json['marital_status'];
    maritalDate = json['marital_date'];
    spouseName = json['spouse_name'];
    spouseContact = json['spouse_contact'];
    mothersName = json['mothers_name'];
    emContact = json['em_contact'];
    empResidentialAddress = json['emp_residential_address'];
    empAddress = json['emp_address'];
    empGender = json['emp_gender'];
    nationality = json['nationality'];
    dateConfirm = json['date_confirm'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    fte = json['fte'];
    jobLoc = json['job_loc'];
    niNo = json['ni_no'];
    emName = json['em_name'];
    emRelation = json['em_relation'];
    emEmail = json['em_email'];
    emPhone = json['em_phone'];
    emAddress = json['em_address'];
    natId = json['nat_id'];
    placeIss = json['place_iss'];
    issDate = json['iss_date'];
    expDate = json['exp_date'];
    passNation = json['pass_nation'];
    countryResidence = json['country_residence'];
    countryBirth = json['country_birth'];
    placeBirth = json['place_birth'];
    passDocNo = json['pass_doc_no'];
    passNat = json['pass_nat'];
    issueBy = json['issue_by'];
    pasIssDate = json['pas_iss_date'];
    passExpDate = json['pass_exp_date'];
    passReviewDate = json['pass_review_date'];
    eliStatus = json['eli_status'];
    passDocu = json['pass_docu'];
    curPass = json['cur_pass'];
    remarks = json['remarks'];
    visaDocNo = json['visa_doc_no'];
    visaNat = json['visa_nat'];
    visaIssue = json['visa_issue'];
    visaIssueDate = json['visa_issue_date'];
    visaExpDate = json['visa_exp_date'];
    visaReviewDate = json['visa_review_date'];
    visaEliStatus = json['visa_eli_status'];
    visaUploadDoc = json['visa_upload_doc'];
    visaCur = json['visa_cur'];
    visaRemarks = json['visa_remarks'];
    driveDoc = json['drive_doc'];
    licenNum = json['licen_num'];
    linExpDate = json['lin_exp_date'];
    currency = json['currency'];
    minWork = json['min_work'];
    minRate = json['min_rate'];
    daily = json['daily'];
    taxEmp = json['tax_emp'];
    taxRef = json['tax_ref'];
    taxPer = json['tax_per'];
    prAddProof = json['pr_add_proof'];
    psAddProof = json['ps_add_proof'];
    disRemarks = json['dis_remarks'];
    criRemarks = json['cri_remarks'];
    criminal = json['criminal'];
    titleofLicense = json['titleof_license'];
    cfLicenseNumber = json['cf_license_number'];
    cfStartDate = json['cf_start_date'];
    cfEndDate = json['cf_end_date'];
    verifyStatus = json['verify_status'];
    wedgesPaymode = json['wedges_paymode'];
    relationOthers = json['relation_others'];
    eussRefNo = json['euss_ref_no'];
    eussNation = json['euss_nation'];
    eussIssueDate = json['euss_issue_date'];
    eussExpDate = json['euss_exp_date'];
    eussReviewDate = json['euss_review_date'];
    eussUploadDoc = json['euss_upload_doc'];
    eussCur = json['euss_cur'];
    eussRemarks = json['euss_remarks'];
    natIdNo = json['nat_id_no'];
    natNation = json['nat_nation'];
    natCountryRes = json['nat_country_res'];
    natIssueDate = json['nat_issue_date'];
    natExpDate = json['nat_exp_date'];
    natReviewDate = json['nat_review_date'];
    natUploadDoc = json['nat_upload_doc'];
    natCur = json['nat_cur'];
    natRemarks = json['nat_remarks'];
    visabackDoc = json['visaback_doc'];
    dbsRefNo = json['dbs_ref_no'];
    dbsNation = json['dbs_nation'];
    dbsIssueDate = json['dbs_issue_date'];
    dbsExpDate = json['dbs_exp_date'];
    dbsReviewDate = json['dbs_review_date'];
    dbsUploadDoc = json['dbs_upload_doc'];
    dbsCur = json['dbs_cur'];
    dbsRemarks = json['dbs_remarks'];
    dbsType = json['dbs_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_id'] = this.employeeId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['user_type'] = this.userType;
    data['password'] = this.password;
    data['remember_token'] = this.rememberToken;
    data['status'] = this.status;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['emid'] = this.emid;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['otp'] = this.otp;
    data['emp_code'] = this.empCode;
    data['emp_fname'] = this.empFname;
    data['emp_mname'] = this.empMname;
    data['emp_lname'] = this.empLname;
    data['emp_father_name'] = this.empFatherName;
    data['emp_present_city_class'] = this.empPresentCityClass;
    data['emp_residential_distance'] = this.empResidentialDistance;
    data['emp_home_town'] = this.empHomeTown;
    data['emp_nearest_railway'] = this.empNearestRailway;
    data['emp_caste'] = this.empCaste;
    data['emp_sub_caste'] = this.empSubCaste;
    data['emp_religion'] = this.empReligion;
    data['emp_spouse_working_status'] = this.empSpouseWorkingStatus;
    data['emp_government'] = this.empGovernment;
    data['emp_spouse_quarter'] = this.empSpouseQuarter;
    data['emp_branch'] = this.empBranch;
    data['emp_department'] = this.empDepartment;
    data['emp_designation'] = this.empDesignation;
    data['emp_reporting_auth'] = this.empReportingAuth;
    data['emp_lv_sanc_auth'] = this.empLvSancAuth;
    data['emp_eligible_promotion'] = this.empEligiblePromotion;
    data['emp_dob'] = this.empDob;
    data['emp_doj'] = this.empDoj;
    data['emp_retirement_date'] = this.empRetirementDate;
    data['emp_next_increament_date'] = this.empNextIncreamentDate;
    data['emp_status'] = this.empStatus;
    data['emp_shift_group'] = this.empShiftGroup;
    data['emp_from_date'] = this.empFromDate;
    data['emp_till_date'] = this.empTillDate;
    data['emp_viii_qualification'] = this.empViiiQualification;
    data['emp_viii_dicipline'] = this.empViiiDicipline;
    data['emp_viii_inst_name'] = this.empViiiInstName;
    data['emp_viii_board_name'] = this.empViiiBoardName;
    data['emp_viii_pass_year'] = this.empViiiPassYear;
    data['emp_viii_percentage'] = this.empViiiPercentage;
    data['emp_viii_rank'] = this.empViiiRank;
    data['emp_x_qualification'] = this.empXQualification;
    data['emp_x_dicipline'] = this.empXDicipline;
    data['emp_x_institute_name'] = this.empXInstituteName;
    data['emp_x_board_name'] = this.empXBoardName;
    data['emp_x_pass_year'] = this.empXPassYear;
    data['emp_x_percentage'] = this.empXPercentage;
    data['emp_x_rank'] = this.empXRank;
    data['emp_xii_qualification'] = this.empXiiQualification;
    data['emp_xii_dicipline'] = this.empXiiDicipline;
    data['emp_xii_institute_name'] = this.empXiiInstituteName;
    data['emp_xii_board_name'] = this.empXiiBoardName;
    data['emp_xii_pass_year'] = this.empXiiPassYear;
    data['emp_xii_percentage'] = this.empXiiPercentage;
    data['emp_xii_rank'] = this.empXiiRank;
    data['emp_graduate_qualification'] = this.empGraduateQualification;
    data['emp_graduate_dicipline'] = this.empGraduateDicipline;
    data['emp_graduate_institute_name'] = this.empGraduateInstituteName;
    data['emp_graduate_board_name'] = this.empGraduateBoardName;
    data['emp_graduate_pass_year'] = this.empGraduatePassYear;
    data['emp_graduate_percentage'] = this.empGraduatePercentage;
    data['emp_graduate_rank'] = this.empGraduateRank;
    data['emp_pgraduate_qualification'] = this.empPgraduateQualification;
    data['emp_pgraduate_dicipline'] = this.empPgraduateDicipline;
    data['emp_pgraduate_institute_name'] = this.empPgraduateInstituteName;
    data['emp_pgraduate_board_name'] = this.empPgraduateBoardName;
    data['emp_pgraduate_pass_year'] = this.empPgraduatePassYear;
    data['emp_pgraduate_percentage'] = this.empPgraduatePercentage;
    data['emp_pgraduate_rank'] = this.empPgraduateRank;
    data['emp_other_qualification'] = this.empOtherQualification;
    data['emp_other_dicipline'] = this.empOtherDicipline;
    data['emp_other_inst_name'] = this.empOtherInstName;
    data['emp_other_board_name'] = this.empOtherBoardName;
    data['emp_other_pass_year'] = this.empOtherPassYear;
    data['emp_other_percentage'] = this.empOtherPercentage;
    data['emp_other_rank'] = this.empOtherRank;
    data['nominee_name_one'] = this.nomineeNameOne;
    data['nominee_relationship_one'] = this.nomineeRelationshipOne;
    data['emp_nomination_share_one'] = this.empNominationShareOne;
    data['emp_nomination_share_two'] = this.empNominationShareTwo;
    data['emp_nomination_share_three'] = this.empNominationShareThree;
    data['emp_nomination_share_four'] = this.empNominationShareFour;
    data['nominee_dob_one'] = this.nomineeDobOne;
    data['nominee_name_two'] = this.nomineeNameTwo;
    data['nominee_relationship_two'] = this.nomineeRelationshipTwo;
    data['nominee_dob_two'] = this.nomineeDobTwo;
    data['emp_nomination_name_three'] = this.empNominationNameThree;
    data['emp_nomination_relation_three'] = this.empNominationRelationThree;
    data['emp_nomination_dob_three'] = this.empNominationDobThree;
    data['emp_nomination_name_four'] = this.empNominationNameFour;
    data['emp_nomination_relation_four'] = this.empNominationRelationFour;
    data['emp_nomination_dob_four'] = this.empNominationDobFour;
    data['emp_blood_grp'] = this.empBloodGrp;
    data['emp_eye_sight_left'] = this.empEyeSightLeft;
    data['emp_eye_sight_right'] = this.empEyeSightRight;
    data['emp_family_plan_status'] = this.empFamilyPlanStatus;
    data['emp_family_plan_date'] = this.empFamilyPlanDate;
    data['emp_height'] = this.empHeight;
    data['emp_weight'] = this.empWeight;
    data['emp_identification_mark_one'] = this.empIdentificationMarkOne;
    data['emp_identification_mark_two'] = this.empIdentificationMarkTwo;
    data['emp_physical_status'] = this.empPhysicalStatus;
    data['emp_pr_street_no'] = this.empPrStreetNo;
    data['emp_pr_city'] = this.empPrCity;
    data['emp_pr_state'] = this.empPrState;
    data['emp_pr_country'] = this.empPrCountry;
    data['emp_pr_pincode'] = this.empPrPincode;
    data['emp_pr_mobile'] = this.empPrMobile;
    data['emp_per_post_office'] = this.empPerPostOffice;
    data['emp_per_village'] = this.empPerVillage;
    data['emp_per_dist'] = this.empPerDist;
    data['emp_per_policestation'] = this.empPerPolicestation;
    data['emp_ps_street_no'] = this.empPsStreetNo;
    data['emp_ps_city'] = this.empPsCity;
    data['emp_ps_state'] = this.empPsState;
    data['emp_ps_country'] = this.empPsCountry;
    data['emp_ps_pincode'] = this.empPsPincode;
    data['emp_ps_phone'] = this.empPsPhone;
    data['emp_ps_mobile'] = this.empPsMobile;
    data['emp_ps_email'] = this.empPsEmail;
    data['emp_ps_village'] = this.empPsVillage;
    data['emp_ps_post_office'] = this.empPsPostOffice;
    data['emp_ps_dist'] = this.empPsDist;
    data['emp_ps_policestation'] = this.empPsPolicestation;
    data['emp_grade'] = this.empGrade;
    data['emp_group_name'] = this.empGroupName;
    data['emp_pay_scale'] = this.empPayScale;
    data['emp_pension_no'] = this.empPensionNo;
    data['emp_pay_type'] = this.empPayType;
    data['emp_passport_no'] = this.empPassportNo;
    data['emp_time_office_code'] = this.empTimeOfficeCode;
    data['emp_pf_no'] = this.empPfNo;
    data['emp_pan_no'] = this.empPanNo;
    data['emp_payment_type'] = this.empPaymentType;
    data['emp_bank_name'] = this.empBankName;
    data['bank_branch_id'] = this.bankBranchId;
    data['emp_sort_code'] = this.empSortCode;
    data['emp_account_no'] = this.empAccountNo;
    data['emp_aadhar_no'] = this.empAadharNo;
    data['emp_image'] = this.empImage;
    data['nominee_relationship_address_two'] =
        this.nomineeRelationshipAddressTwo;
    data['nominee_relationship_address'] = this.nomineeRelationshipAddress;
    data['commuted_status'] = this.commutedStatus;
    data['commuted_value'] = this.commutedValue;
    data['marital_status'] = this.maritalStatus;
    data['marital_date'] = this.maritalDate;
    data['spouse_name'] = this.spouseName;
    data['spouse_contact'] = this.spouseContact;
    data['mothers_name'] = this.mothersName;
    data['em_contact'] = this.emContact;
    data['emp_residential_address'] = this.empResidentialAddress;
    data['emp_address'] = this.empAddress;
    data['emp_gender'] = this.empGender;
    data['nationality'] = this.nationality;
    data['date_confirm'] = this.dateConfirm;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['fte'] = this.fte;
    data['job_loc'] = this.jobLoc;
    data['ni_no'] = this.niNo;
    data['em_name'] = this.emName;
    data['em_relation'] = this.emRelation;
    data['em_email'] = this.emEmail;
    data['em_phone'] = this.emPhone;
    data['em_address'] = this.emAddress;
    data['nat_id'] = this.natId;
    data['place_iss'] = this.placeIss;
    data['iss_date'] = this.issDate;
    data['exp_date'] = this.expDate;
    data['pass_nation'] = this.passNation;
    data['country_residence'] = this.countryResidence;
    data['country_birth'] = this.countryBirth;
    data['place_birth'] = this.placeBirth;
    data['pass_doc_no'] = this.passDocNo;
    data['pass_nat'] = this.passNat;
    data['issue_by'] = this.issueBy;
    data['pas_iss_date'] = this.pasIssDate;
    data['pass_exp_date'] = this.passExpDate;
    data['pass_review_date'] = this.passReviewDate;
    data['eli_status'] = this.eliStatus;
    data['pass_docu'] = this.passDocu;
    data['cur_pass'] = this.curPass;
    data['remarks'] = this.remarks;
    data['visa_doc_no'] = this.visaDocNo;
    data['visa_nat'] = this.visaNat;
    data['visa_issue'] = this.visaIssue;
    data['visa_issue_date'] = this.visaIssueDate;
    data['visa_exp_date'] = this.visaExpDate;
    data['visa_review_date'] = this.visaReviewDate;
    data['visa_eli_status'] = this.visaEliStatus;
    data['visa_upload_doc'] = this.visaUploadDoc;
    data['visa_cur'] = this.visaCur;
    data['visa_remarks'] = this.visaRemarks;
    data['drive_doc'] = this.driveDoc;
    data['licen_num'] = this.licenNum;
    data['lin_exp_date'] = this.linExpDate;
    data['currency'] = this.currency;
    data['min_work'] = this.minWork;
    data['min_rate'] = this.minRate;
    data['daily'] = this.daily;
    data['tax_emp'] = this.taxEmp;
    data['tax_ref'] = this.taxRef;
    data['tax_per'] = this.taxPer;
    data['pr_add_proof'] = this.prAddProof;
    data['ps_add_proof'] = this.psAddProof;
    data['dis_remarks'] = this.disRemarks;
    data['cri_remarks'] = this.criRemarks;
    data['criminal'] = this.criminal;
    data['titleof_license'] = this.titleofLicense;
    data['cf_license_number'] = this.cfLicenseNumber;
    data['cf_start_date'] = this.cfStartDate;
    data['cf_end_date'] = this.cfEndDate;
    data['verify_status'] = this.verifyStatus;
    data['wedges_paymode'] = this.wedgesPaymode;
    data['relation_others'] = this.relationOthers;
    data['euss_ref_no'] = this.eussRefNo;
    data['euss_nation'] = this.eussNation;
    data['euss_issue_date'] = this.eussIssueDate;
    data['euss_exp_date'] = this.eussExpDate;
    data['euss_review_date'] = this.eussReviewDate;
    data['euss_upload_doc'] = this.eussUploadDoc;
    data['euss_cur'] = this.eussCur;
    data['euss_remarks'] = this.eussRemarks;
    data['nat_id_no'] = this.natIdNo;
    data['nat_nation'] = this.natNation;
    data['nat_country_res'] = this.natCountryRes;
    data['nat_issue_date'] = this.natIssueDate;
    data['nat_exp_date'] = this.natExpDate;
    data['nat_review_date'] = this.natReviewDate;
    data['nat_upload_doc'] = this.natUploadDoc;
    data['nat_cur'] = this.natCur;
    data['nat_remarks'] = this.natRemarks;
    data['visaback_doc'] = this.visabackDoc;
    data['dbs_ref_no'] = this.dbsRefNo;
    data['dbs_nation'] = this.dbsNation;
    data['dbs_issue_date'] = this.dbsIssueDate;
    data['dbs_exp_date'] = this.dbsExpDate;
    data['dbs_review_date'] = this.dbsReviewDate;
    data['dbs_upload_doc'] = this.dbsUploadDoc;
    data['dbs_cur'] = this.dbsCur;
    data['dbs_remarks'] = this.dbsRemarks;
    data['dbs_type'] = this.dbsType;
    return data;
  }
}
