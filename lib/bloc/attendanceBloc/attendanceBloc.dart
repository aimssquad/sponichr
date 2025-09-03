import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/attendance_model/attendance_list_data_model.dart';
import 'package:swc/data_model/attendance_model/attendance_status_model.dart';
import 'package:swc/data_model/attendance_model/break_start_end_data_model.dart';
import 'package:swc/data_model/attendance_model/break_status_data_model.dart';
import 'package:swc/repository/attendance_repo/attendance_repository.dart';
import 'package:swc/services/location.dart';
part 'attendanceEvent.dart';
part 'attendanceState.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState>{
  AttendanceBloc():super(AttendanceLoadingState()){

    on<AttendanceStatusCheckEvent>(_onAttendanceStatusCheck);
    on<AttendanceClockInClockOutEvent>(_onAttendanceClockInClockOut);
    on<AttendanceListGetEvent>(_onAttendanceListGet);
    on<BreakStatusCheckEvent>(_onBreakStatusCheck);
    on<BreakStartEndEvent>(_onBreakStartEnd);
  }

  // models
  AttendanceStatusModel? attendanceStatus;
  AttendanceListDataModel? attendanceListData;
  BreakStatusCheckDataModel? breakStatusCheckData;
  BreakStartEndDataModel? breakStartEndData;

  // fields
  bool? todayClockIn;
  bool? todayClockOut;
  DateTime startDate=DateTime.now().subtract(const Duration(days: 7));
  DateTime endDate = DateTime.now();





  Future<void> _onAttendanceStatusCheck(AttendanceStatusCheckEvent event, emit)async{
    try{
      emit(AttendanceLoadingState());
      Map<String,dynamic> responseData=await AttendanceRepository.getEmployeeAttendanceStatus(employeeAttendanceStatus);
      if(responseData['flag']==1){
        attendanceStatus= AttendanceStatusModel.fromJson(responseData);
        if(attendanceStatus!.data!.isEmpty){
          todayClockIn=false;
          todayClockOut=false;
        }else{
          todayClockIn=true;
          if(attendanceStatus!.data!.first.timeOut!.isEmpty){
            todayClockOut=false;
          }else{
            todayClockOut=true;
          }
        }
        add(BreakStatusCheckEvent());
        emit(InitAttendanceState());
      }else{
        emit(AttendanceErrorState(msg: responseData['message']));
        emit(InitAttendanceState());
      }
    }catch(e){
      emit(InitAttendanceState());
      emit(AttendanceErrorState(msg: e.toString()));
    }
  }

  Future<void> _onAttendanceClockInClockOut(AttendanceClockInClockOutEvent event, emit)async{
    try{
      emit(AttendanceLoadingState());
      Position position= await LocationService.getCurrentLocation();
      String? location=await LocationService.getCurrentLocationAddress();
      Map<String, dynamic> data={
        'date':(DateFormat('yyyy-MM-dd').format(DateTime.now())).toString(),
        'time':(DateFormat('HH:mm').format(DateTime.now())).toString(),
        'location':location,
        'latitude':position.latitude.toString(),
        'longitude':position.longitude.toString(),
        'device_id':'123',
        'location_accuracy':'12.1',
        'punch_type':'manual',
        'remarks':'test'
      };
      Map<String,dynamic> responseData=await AttendanceRepository.employeeClockInClockOut(employeeClockInClockOut, data);
      if(responseData['flag']==1){
        Map<String,dynamic> responseData1=await AttendanceRepository.getEmployeeAttendanceStatus(employeeAttendanceStatus);
        if(responseData1['flag']==1){
          attendanceStatus= AttendanceStatusModel.fromJson(responseData1);
          if(attendanceStatus!.data!.isEmpty){
            todayClockIn=false;
            todayClockOut=false;
          }else{
            todayClockIn=true;
            if(attendanceStatus!.data!.first.timeOut!.isEmpty){
              todayClockOut=false;
            }else{
              todayClockOut=true;
            }
          }
          add(AttendanceListGetEvent());
        }else{
          emit(AttendanceErrorState(msg: responseData1['message']));
        }
        emit(InitAttendanceState());
        emit(AttendanceSuccessState(msg: responseData['message']));
      }else{
        emit(AttendanceErrorState(msg: responseData['message']));
      }
    }catch(e){
      emit(AttendanceErrorState(msg: e.toString()));
    }
  }

  Future<void> _onAttendanceListGet(AttendanceListGetEvent event, emit)async{
    emit(AttendanceLoadingState());
    Map<String, dynamic> data={
      'from_date':startDate.toString().substring(0,10),
      'to_date':endDate.toString().substring(0,10)
    };
    try{
      Map<String, dynamic> responseData= await AttendanceRepository.getEmployeeAttendanceList(employeeAttendanceList, data);
      if(responseData['flag']==1){
        attendanceListData=AttendanceListDataModel.fromJson(responseData);
        emit(InitAttendanceState());
      }else{
        emit(AttendanceErrorState(msg: responseData['message']));
        emit(InitAttendanceState());
      }

    }catch(e){
      emit(AttendanceErrorState(msg: e.toString()));
      emit(InitAttendanceState());
    }
  }

  Future<void> _onBreakStatusCheck(BreakStatusCheckEvent event, emit)async{
    emit(AttendanceLoadingState());
    try{
      Map<String, dynamic> responseData= await AttendanceRepository.getEmployeeBreakStatus(employeeBreakStatus);
      if(responseData['flag']==1){
        breakStatusCheckData = await BreakStatusCheckDataModel.fromJson(responseData);
        emit(InitAttendanceState());
      }else{
        emit(AttendanceErrorState(msg: responseData['message']));
        emit(InitAttendanceState());
      }

    }catch(e){
      emit(AttendanceErrorState(msg: e.toString()));
      emit(InitAttendanceState());
    }

  }

  Future<void> _onBreakStartEnd(BreakStartEndEvent event, emit)async{
    emit(AttendanceLoadingState());
    try{
      Position position= await LocationService.getCurrentLocation();
      String? location=await LocationService.getCurrentLocationAddress();
      Map<String, dynamic> breakPayloadData={
        'break_date':(DateFormat('yyyy-MM-dd').format(DateTime.now())).toString(),
        'break_time':(DateFormat('HH:mm').format(DateTime.now())).toString(),
        'break_location':location,
        'break_latitude':position.latitude.toString(),
        'break_longitude':position.longitude.toString(),
        'break_device_id':'abcd123df',
        'punch_type':'GPS',
      };
      print('data::: $breakPayloadData');
      Map<String, dynamic> responseData= await AttendanceRepository.employeeBreakStartBreakOut(employeeCreateBreak, breakPayloadData);
      if(responseData['flag']==1){
        breakStartEndData= BreakStartEndDataModel.fromJson(responseData);
        emit(AttendanceSuccessState(msg: responseData['message']));
        emit(InitAttendanceState());
      }else{
        emit(AttendanceErrorState(msg: responseData['message']));
        emit(InitAttendanceState());
      }

    }catch(e){
      emit(AttendanceErrorState(msg: e.toString()));
      emit(InitAttendanceState());
    }
  }

}