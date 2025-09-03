part of'homeBloc.dart';
abstract class HomeState{
  const HomeState();
}

class InItHomeState extends HomeState{

}

class HomeDataState extends HomeState{
  EmployeeLoginDataModel employeeLoginData;
  HomeMenuDataModel homeMenuData;
  HomeDataState({
    required this.employeeLoginData,
    required this.homeMenuData,
});
}

class HomeErrorState extends HomeState{
  final String msg;
  HomeErrorState({
    required this.msg
});
}

// logout popup state
class LogoutPopupState extends HomeState{

}

// geofence enter state
class GeofenceEnterState extends HomeState{

}

// geofence exit state
class GeofenceExitState extends HomeState{

}

// show employee birthday popups
class ShowEmployeeBirthdayPopups extends HomeState{
 final EmployeeBirthdayDataModel employeeBirthdayData;
 ShowEmployeeBirthdayPopups({
   required this.employeeBirthdayData
});
}