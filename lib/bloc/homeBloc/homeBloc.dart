import 'package:bloc/bloc.dart';
import 'package:geofencing_api/geofencing_api.dart';
import 'package:swc/const%20/local_storage_keys.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/auth_model/employee_login_data.dart';
import 'package:swc/data_model/home_model/employee_birthday_datamodel.dart';
import 'package:swc/data_model/home_model/home_menu_data_model.dart';
import 'package:swc/data_model/leave_model/employee_emai_list_data_model.dart';
import 'package:swc/repository/auth_repo/auth_repository.dart';
import 'package:swc/repository/home_repo/home_repository.dart';
import 'package:swc/services/jeo_fence.dart';
import 'package:swc/services/local_storage.dart';
part 'homeEvent.dart';
part 'homeState.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState>{
  HomeBloc(): super(InItHomeState()){
    on<GetHomeDataEvent>(_onGetHomeData);
    on<UserLogoutPopupEvent>(_onUserLogoutPopup);
    on<UserLogOutEvent>(_onUserLogOut);
    on<CheckEmployeeBirthdayEvent>(_onCheckEmployeeBirthday);
    on<GeofenceServiceStartEvent>(_onGeofenceServiceStart);
    on<GeofenceEnterPopupEvent>(_onGeofenceEnter);
    on<GeofenceExitPopupEvent>(_onGeofenceExit);


    add((GetHomeDataEvent()));
  }

  EmployeeLoginDataModel? employeeLoginDataModel;
  HomeMenuDataModel? homeMenuData;
  EmployeeBirthdayDataModel? employeeBirthdayData;


  // get home data
  Future<void> _onGetHomeData(GetHomeDataEvent event, emit)async{
    final String? email=await LocalStorage.getStringFromLocal(userEmail);
    final String? password=await LocalStorage.getStringFromLocal(userPassword);
    try{
      Map<String, dynamic> postData={
        'email': email,
        'password': password
      };

      Map<String,dynamic> responseData=await AuthRepository.getUserLoginData(userLogin,postData);
      Map<String, dynamic> menuData=await HomeRepository.getUserHomeMenuData(homeMenu);
      if(menuData['flag']==1){
        homeMenuData= HomeMenuDataModel.fromJson(menuData);
      }
      else{
        emit(HomeErrorState(msg: menuData['message']));
      }
      if(responseData['flag']==1){
        employeeLoginDataModel= EmployeeLoginDataModel.fromJson(responseData);
        emit(HomeDataState(employeeLoginData: employeeLoginDataModel!,homeMenuData: homeMenuData!));
      }else{
        emit(HomeErrorState(msg: responseData['message']));
      }
      // geofence service start
      add(GeofenceServiceStartEvent());
      // employee birthday check
      add(CheckEmployeeBirthdayEvent());
    }catch(e){
      emit(HomeErrorState(msg: e.toString()));
    }
  }

  // user logout popup
  Future<void> _onUserLogoutPopup(event,emit)async{
    emit(LogoutPopupState());
  }


  //user logout
  Future<void> _onUserLogOut(UserLogOutEvent event, emit)async{
    emit(InItHomeState());
    try{
      await Future.delayed(const Duration(seconds: 2));
      await LocalStorage.clearLocalStorageData();
      //add(AuthCheckAndRefreshEvent());
    }catch(e){
      emit(HomeErrorState(msg: e.toString()));
    }

  }

  // on check employee birthday
  Future<void> _onCheckEmployeeBirthday(CheckEmployeeBirthdayEvent event, emit)async{
    try{
      Map<String,dynamic> responseData=await HomeRepository.getEmployeeBirthdayData(employeeBirthdayList);
      if(responseData['flag']==1){
        employeeBirthdayData=EmployeeBirthdayDataModel.fromJson(responseData);
        emit(ShowEmployeeBirthdayPopups(employeeBirthdayData: employeeBirthdayData!));
        emit(HomeDataState(employeeLoginData: employeeLoginDataModel!,homeMenuData: homeMenuData!));
      }
      else{

      }
    }catch(e){

    }
  }

  // on geofence service start
  Future<void> _onGeofenceServiceStart(GeofenceServiceStartEvent event, emit)async{
    // regions
    final Set<GeofenceRegion> _regions = {
      GeofenceRegion.circular(
        id: 'circular_region',
        data: {
          'name': 'National Museum of Korea',
        },
        center: const LatLng(22.556625844285833, 88.36499119814633),
        radius: 100,
        loiteringDelay: 60 * 1000,
      ),
    };
    await GeoFence().requestLocationPermission();
    GeoFence().setupGeofencing();
    Geofencing.instance.addRegions(_regions);
    Geofencing.instance.addGeofenceStatusChangedListener(_onGeofenceStatusChanged);
    Geofencing.instance.addGeofenceErrorCallbackListener(_onGeofenceError);

    // You can add listeners as needed.
    //Geofencing.instance.addLocationChangedListener(LocationChanged);
    //Geofencing.instance.addLocationServicesStatusChangedListener(LocationServicesStatusChanged);

    await Geofencing.instance.start(regions: _regions);
  }

  Future<void> _onGeofenceStatusChanged(GeofenceRegion geofenceRegion, GeofenceStatus geofenceStatus, Location location,
      ) async {
    final String regionId = geofenceRegion.id;
    final String statusName = geofenceStatus.name;
    print('region(id: $regionId) $statusName');
    if(statusName== 'enter'){
      add(GeofenceEnterPopupEvent());
    }else if(statusName == 'exit'){
      add(GeofenceExitPopupEvent());
    }
  }

  void _onGeofenceError(Object error, StackTrace stackTrace) {
    print('error: $error\n$stackTrace');
  }


  // on geofence enter
  Future<void> _onGeofenceEnter(GeofenceEnterPopupEvent event, emit)async{
    emit(GeofenceEnterState());
    emit(HomeDataState(employeeLoginData: employeeLoginDataModel!,homeMenuData: homeMenuData!));
  }

  // on geofence exit
  Future<void> _onGeofenceExit(GeofenceExitPopupEvent event, emit)async{
    emit(GeofenceExitState());
    emit(HomeDataState(employeeLoginData: employeeLoginDataModel!,homeMenuData: homeMenuData!));
  }



}