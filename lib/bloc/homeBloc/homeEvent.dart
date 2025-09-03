part of 'homeBloc.dart';
abstract class HomeEvent{
  const HomeEvent();
}

class GetHomeDataEvent extends HomeEvent{

}

//logout
class UserLogOutEvent extends HomeEvent{

}

// logout popup
class UserLogoutPopupEvent extends HomeEvent{

}

// geofence enter popup event
class GeofenceEnterPopupEvent extends HomeEvent{

}

// geofence exit popup event
class GeofenceExitPopupEvent extends HomeEvent{

}

// start geofence service event
class GeofenceServiceStartEvent extends HomeEvent{

}

// check employee birthday
class CheckEmployeeBirthdayEvent extends HomeEvent{

}