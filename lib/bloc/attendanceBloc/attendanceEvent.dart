part of 'attendanceBloc.dart';

abstract class AttendanceEvent{
  const AttendanceEvent();
}


// attendance status check event
 class AttendanceStatusCheckEvent extends AttendanceEvent{

 }

 // clock in clock out event
 class AttendanceClockInClockOutEvent extends AttendanceEvent{

 }

 // attendance list
 class AttendanceListGetEvent extends AttendanceEvent{

 }

 // break status event
 class BreakStatusCheckEvent extends AttendanceEvent{

 }

 // break start break end event
 class BreakStartEndEvent extends AttendanceEvent{

 }

