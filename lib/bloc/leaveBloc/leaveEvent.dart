part of 'leaveBloc.dart';
abstract class LeaveEvent{

}

class GetLeaveListDataEvent extends LeaveEvent{
  final Map<String, dynamic> data;
  GetLeaveListDataEvent({
   required this.data
});

}

class ChangeFilterStartDateEvent extends LeaveEvent{
  final String startDate;
  final String rawStartDate;
  ChangeFilterStartDateEvent({
   required this.startDate,
    required this.rawStartDate
});
}


class ChangeFilterEndDateEvent extends LeaveEvent{
  final String endDate;
  final String rawEndDate;
  ChangeFilterEndDateEvent({
   required this.endDate,
    required this.rawEndDate
});
}

// initial leave apply event
class InitialLeaveApplyEvent extends LeaveEvent{

}

 // selected leave type value change event
 class ChangeLeaveTypeValueEvent extends LeaveEvent{
  final String leaveType;
  final int leaveTypeId;
  ChangeLeaveTypeValueEvent({
    required this.leaveType,
    required this.leaveTypeId
 });
 }

  // leave in hand event leave type wise
  class LeaveInHandEvent extends LeaveEvent{

  }


  // change leave apply from date event
class ChangeLeaveApplyFromDateEvent extends LeaveEvent{
  final String fromDate;
  final DateTime rawDate;

  ChangeLeaveApplyFromDateEvent({
   required this.fromDate,
   required this.rawDate
});
}

 // change leave apply to date event
 class ChangeLeaveApplyToDateEvent extends LeaveEvent{
  final String toDate;
  final DateTime rawDate;

  ChangeLeaveApplyToDateEvent({
    required this.toDate,
    required this.rawDate
 });
 }

 // leave apply after date choose handle error
 class LeaveApplyHandleDateAndLeaveBalaceEvent extends LeaveEvent{

 }

 // add remarks
 class AddRemarksEvent extends LeaveEvent{
  final String remarks;
  AddRemarksEvent({
    required this.remarks
 });
 }

 //add picked file event
 class AddPickedFileEvent extends LeaveEvent{
  final PlatformFile file;
  AddPickedFileEvent({
    required this.file
 });
 }

 //get employee email list event
 class GetEmployeeEmailListEvent extends LeaveEvent{

 }

 // set selected email to employee
 class SetEmailToEmployeeEvent extends LeaveEvent{
  final String email;
  final String name;
  SetEmailToEmployeeEvent({
    required this.email,
    required this.name
 });
 }

 // leave apply event
 class LeaveApplyEvent extends LeaveEvent{

 }

 //get leave balance event
 class GetLeaveBalanceEvent extends LeaveEvent{

 }

 // get holiday list event
 class GetHolidayListEvent extends LeaveEvent{

 }