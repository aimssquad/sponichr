part of 'leaveBloc.dart';
abstract class LeaveState{

}

class InItLeaveState extends LeaveState{

}

// leave list data state
class LeaveListDataState extends LeaveState{
  final LeaveListDataModel leaveListData;
  LeaveListDataState({
    required this.leaveListData
});
}

// leave success state
class LeaveSuccessState extends LeaveState{
  final String msg;
  LeaveSuccessState({
    required this.msg
});
}

// leave error state
class LeaveErrorState extends LeaveState{
  final String msg;
  LeaveErrorState({
   required this.msg
});
}

class InitialLeaveApplyState extends LeaveState{
  final bool loader;
final LeaveTypeDataModel leaveTypeData;

 InitialLeaveApplyState({
   required this.loader,
   required this.leaveTypeData
});
}

// navigation state
 class NavigateBackState extends LeaveState{

 }

 // leave balance data state
 class LeaveBalanceDataState extends LeaveState{
  EmployeeLeaveBalanceDataModel? employeeLeaveBalanceData;
  LeaveBalanceDataState({
    required this.employeeLeaveBalanceData
 });
 }

 // holiday list data state
 class HolidayListDataState extends LeaveState{
  EmployeeHolidayListDataModel? employeeHolidayListData;
  HolidayListDataState({
    required this.employeeHolidayListData
 });
 }