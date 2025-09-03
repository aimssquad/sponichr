part of 'attendanceBloc.dart';

abstract class AttendanceState{
  const AttendanceState();

 }

 // attendance initial state
 class InitAttendanceState extends AttendanceState{

 }

 // Attendance error state
 class AttendanceErrorState extends AttendanceState{
  final String msg;
  AttendanceErrorState({
    required this.msg
 });
}

 // attendance success state
 class AttendanceSuccessState extends AttendanceState{
  final String msg;
  AttendanceSuccessState({
    required this.msg
 });
 }

 // attendance loading state
 class AttendanceLoadingState extends AttendanceState{

 }

