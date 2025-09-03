import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/leave_model/employee_emai_list_data_model.dart';
import 'package:swc/data_model/leave_model/employee_leave_balance_data_model.dart';
import 'package:swc/data_model/leave_model/holiday_data_model.dart';
import 'package:swc/data_model/leave_model/leave_in_hand_data_model.dart';
import 'package:swc/data_model/leave_model/leave_list_data_model.dart';
import 'package:swc/data_model/leave_model/leave_type_data_model.dart';
import 'package:swc/repository/leave_repo/leave_repository.dart';
 part 'leaveEvent.dart';
 part 'leaveState.dart';

class LeaveBloc extends Bloc<LeaveEvent, LeaveState>{

  LeaveBloc():super(InItLeaveState()){
    on<GetLeaveListDataEvent>(_onGetLeaveListData);
    on<ChangeFilterStartDateEvent>(_onChangeFilterStartDate);
    on<ChangeFilterEndDateEvent>(_onChangeFilterEndDate);
    on<InitialLeaveApplyEvent>(_onInitialLeaveApply);
    on<ChangeLeaveTypeValueEvent>(_onChangeLeaveTypeValue);
    on<LeaveInHandEvent>(_onLeaveInHand);
    on<ChangeLeaveApplyFromDateEvent>(_onChangeLeaveApplyFromDate);
    on<ChangeLeaveApplyToDateEvent>(_onChangeLeaveApplyToDate);
    on<LeaveApplyHandleDateAndLeaveBalaceEvent>(_onLeaveApplyHandleDateAndLeaveBalance);
    on<AddRemarksEvent>(_onAddRemarks);
    on<AddPickedFileEvent>(_onAddPickedFile);
    on<GetEmployeeEmailListEvent>(_onGetEmployeeEmailList);
    on<SetEmailToEmployeeEvent>(_onSetEmailToEmployee);
    on<LeaveApplyEvent>(_onLeaveApply);
    on<GetLeaveBalanceEvent>(_onGetLeaveBalance);
    on<GetHolidayListEvent>(_onGetHolidayList);
  }

  LeaveListDataModel? leaveListData;
  LeaveTypeDataModel? leaveTypeData;
  LeaveInHandDataModel? leaveInHandData;
  EmployeeEmailListDataModel? employeeEmailListData;
  EmployeeLeaveBalanceDataModel? employeeLeaveBalanceData;
  EmployeeHolidayListDataModel? employeeHolidayListData;
  String apiFromDate ='';
  String apiToDate = DateTime.now().toString().substring(0,10);
  String filterStartDate ='Start Date';//DateFormat("dd MMM, yyyy").format(DateTime.now());
  String filterEndDate =DateFormat("dd MMM, yyyy").format(DateTime.now());
  String selectedLeaveType =selectLeaveType;
  int selectedLeaveTypeId=0;
  String leaveApplyFromDate= selectADate;
  String leaveApplyToDate= selectADate;
  DateTime? leaveApplyRawFromDate;
  DateTime? leaveApplyRawToDate;
  String? remarks;
  String pickedFileName= addAttachment;
  String selectedMailToEmployee= searchEmployee;
  String? selectedMailIdForNotify;
  PlatformFile? pickedFile;
  bool showEmployeeEmailList =false;
  int? leaveBalanceForSelectedLeaveType;
  int? noOfDaysFromSelectedDates;


  // formate date for filter date for get leave-list api call
  String formateFilterDate(String date){
    DateFormat inputFormat = DateFormat("dd MMM, yyyy", "fr_FR"); // French month name
    DateFormat outputFormat = DateFormat("yyyy-MM-dd");
    DateTime parsedDate = inputFormat.parse(date);
    String formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }




  //get leave list data
  Future<void> _onGetLeaveListData(GetLeaveListDataEvent event, emit)async{
    try{
      Map<String, dynamic> responseData = await LeaveRepository.getLeaveListData(leaveList,event.data);
      if(responseData['flag']==1){
        leaveListData = LeaveListDataModel.fromJson(responseData);
        emit(LeaveListDataState(leaveListData: leaveListData!));
        
      }else{
        emit(LeaveErrorState(msg: responseData['message']));
      }
    }catch(e){
      emit(LeaveErrorState(msg: e.toString()));
    }
  }


  // change start date
  Future<void> _onChangeFilterStartDate(ChangeFilterStartDateEvent event, emit)async{
    if(filterStartDate != event.startDate){
      filterStartDate=event.startDate;
      apiFromDate= event.rawStartDate.substring(0,10);
      add(GetLeaveListDataEvent(data: {"from_date": apiFromDate, "to_date": apiToDate}));
    }

  }

  // change end date
  Future<void> _onChangeFilterEndDate(ChangeFilterEndDateEvent event, emit)async{
    if(filterEndDate != event.endDate){
      filterEndDate = event.endDate;
      apiToDate=event.rawEndDate.substring(0,10);
      add(GetLeaveListDataEvent(data: {"from_date": apiFromDate, "to_date": apiToDate}));
    }
  }

  //on initial leave apply
Future<void> _onInitialLeaveApply(InitialLeaveApplyEvent event, emit)async{
    try{
      Map<String, dynamic> responseData =await LeaveRepository.getLeaveTypeData(leaveTypes);
      if(responseData['flag']==1){
        leaveTypeData= LeaveTypeDataModel.fromJson(responseData);
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
      }

    }catch(e){

    }
}

 // on change leave type value
 Future<void> _onChangeLeaveTypeValue(ChangeLeaveTypeValueEvent event, emit)async{
    selectedLeaveType=event.leaveType;
    selectedLeaveTypeId=event.leaveTypeId;
    add(LeaveInHandEvent());
    emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
 }


 // on leave in hand
 Future<void> _onLeaveInHand(LeaveInHandEvent event, emit)async{
    Map<String, dynamic> data={
      "leave_type_id": selectedLeaveTypeId.toString()
    };

    try{
      Map<String, dynamic> responseData= await LeaveRepository.getLeaveInHand(leaveInHand, data);
      if(responseData['flag']==1){
        leaveInHandData= LeaveInHandDataModel.fromJson(responseData);
        leaveBalanceForSelectedLeaveType=leaveInHandData!.data!.leaveInHand!;
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
      }
    }catch(e){
      print(e.toString());
    }
 }

 // onchange leave apply from date
 Future<void> _onChangeLeaveApplyFromDate(ChangeLeaveApplyFromDateEvent event, emit)async{
    if(event.rawDate.isAfter(DateTime.now())==true){
      if(leaveApplyFromDate != event.fromDate){
        leaveApplyFromDate= event.fromDate;
        leaveApplyRawFromDate=event.rawDate;
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
        add(LeaveApplyHandleDateAndLeaveBalaceEvent());
      }
    }else{
      leaveApplyFromDate=selectADate;
      emit(LeaveErrorState(msg: 'On or before current date not allowed!'));
      emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
    }

 }

 // onchange leave apply to date
 Future<void> _onChangeLeaveApplyToDate(ChangeLeaveApplyToDateEvent event, emit)async{
    print('date check: ${event.rawDate.isAfter(DateTime.now())}');
    if(event.rawDate.isAfter(DateTime.now())==true){
      if(leaveApplyToDate != event.toDate){
        leaveApplyToDate=event.toDate;
        leaveApplyRawToDate=event.rawDate;
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
        add(LeaveApplyHandleDateAndLeaveBalaceEvent());
      }
    }else{
      leaveApplyToDate=selectADate;
      emit(LeaveErrorState(msg: 'On or before current date not allowed!'));
      emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
    }
 }

 // on handle leave balance and date error
 Future<void> _onLeaveApplyHandleDateAndLeaveBalance(LeaveApplyHandleDateAndLeaveBalaceEvent event, emit)async{
    print('leave count: ${leaveApplyRawToDate!.difference(leaveApplyRawFromDate!).inDays +1}');
   if(leaveApplyRawFromDate !=null && leaveApplyRawToDate !=null){
     if(leaveApplyRawToDate!.isBefore(leaveApplyRawFromDate!)){
       emit(LeaveErrorState(msg: 'Select From Date and To Date in correct order!'));
       emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
     }else{
       int diff= leaveApplyRawToDate!.difference(leaveApplyRawFromDate!).inDays+1 ;
       noOfDaysFromSelectedDates=diff;
       emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
       try{
         if(diff> leaveInHandData!.data!.leaveInHand!){
           leaveApplyToDate=selectADate;
           emit(LeaveErrorState(msg: 'You do not have sufficient leave balance!'));
           emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
         }
       }catch(e){
         emit(LeaveErrorState(msg: 'Please select leave type first!'));
         emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
       }
     }
   }
 }

 // on add remarks
 Future<void> _onAddRemarks(AddRemarksEvent event, emit)async{
    print('remarks: $remarks');
    if(remarks != event.remarks && event.remarks.isNotEmpty){
      remarks= event.remarks;
      emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
    }
 }

 // on add picked file
 Future<void> _onAddPickedFile(AddPickedFileEvent event, emit)async{
    pickedFile=event.file;
    pickedFileName=event.file.name;
    print('file name: $pickedFileName');
    emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
   }

  // on get employee emial list
 Future<void> _onGetEmployeeEmailList(GetEmployeeEmailListEvent event, emit)async{
    emit(InitialLeaveApplyState(loader: true, leaveTypeData: leaveTypeData!));
    try{
      Map<String, dynamic > responseData= await LeaveRepository.getEmployeeEmailList(employeeEmailList);
      if(responseData['flag']==1){
        employeeEmailListData= EmployeeEmailListDataModel.fromJson(responseData);
        showEmployeeEmailList=true;
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
      }
    }catch(e){

    }
 }

 // on set email to employee
 Future<void> _onSetEmailToEmployee(SetEmailToEmployeeEvent event, emit)async{
    selectedMailToEmployee= event.name;
    selectedMailIdForNotify=event.email;
    showEmployeeEmailList=false;
    emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
 }

 //on leave apply
 Future<void> _onLeaveApply(LeaveApplyEvent event, emit)async{
    emit(InitialLeaveApplyState(loader: true, leaveTypeData: leaveTypeData!));
    try{
      if(selectedLeaveTypeId==0 || leaveApplyRawFromDate ==null || leaveApplyRawToDate==null){
        emit(LeaveErrorState(msg: 'Please fill all the mandatory fields!'),);
        emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
      }else{
        Map<String, dynamic> responseData =await LeaveRepository.leaveApply(leaveApplyRequest, pickedFile??null, [selectedLeaveTypeId.toString(), leaveApplyRawFromDate.toString().substring(0,10), leaveApplyRawToDate.toString().substring(0,10), '1', remarks==null?'':remarks!, selectedMailIdForNotify==null?'':selectedMailIdForNotify!]);
        print('leave apply response data: $responseData');
        if(responseData['flag']==1){
          emit(LeaveSuccessState(msg: responseData['message']));
          emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
          emit(NavigateBackState());

        }
        else{
          emit(LeaveErrorState(msg: responseData['message']),);
          emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
        }
      }
    }catch(e){
      emit(LeaveErrorState(msg: e.toString()),);
      emit(InitialLeaveApplyState(loader: false, leaveTypeData: leaveTypeData!));
    }
 }

 //on get leave balance
 Future<void> _onGetLeaveBalance(GetLeaveBalanceEvent event, emit)async{
    try{
      Map<String, dynamic> responseData =await LeaveRepository.getEmployeeLeaveBalance(employeeLeaveBalance);
      if(responseData['flag']==1){
        employeeLeaveBalanceData= EmployeeLeaveBalanceDataModel.fromJson(responseData);
        emit(LeaveBalanceDataState(employeeLeaveBalanceData: employeeLeaveBalanceData));
      }else{
        emit(LeaveErrorState(msg: responseData['message']));
      }

    }catch(e){

    }
 }

 // on get holiday list
 Future<void> _onGetHolidayList(GetHolidayListEvent event, emit)async{
    try{
      Map<String, dynamic> responseData =await LeaveRepository.getEmployeeLeaveBalance(employeeHolidayList);
      if(responseData['flag']==1){
        employeeHolidayListData=EmployeeHolidayListDataModel.fromJson(responseData);
        emit(HolidayListDataState(employeeHolidayListData: employeeHolidayListData));
      }
      else{
        emit(LeaveErrorState(msg: responseData['message']));
      }
    }catch(e){}
 }


}