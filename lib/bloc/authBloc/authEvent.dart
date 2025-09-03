part of 'authBloc.dart';

abstract class AuthEvent{
  const AuthEvent();
}

// init auth event
class InitAuth extends AuthEvent{

}

// auth check and refresh event
class AuthCheckAndRefreshEvent extends AuthEvent{

}

// is authenticated event
class IsAuthenticatedEvent extends AuthEvent{

}

// user login
class UserLoginEvent extends AuthEvent{
  final String email;
  final String password;

  UserLoginEvent({
    required this.email,
    required this.password,
});
}

// on getUser Login data
class GetUserLoginDataEvent extends AuthEvent{

}

// bottom sheet show event
class ShowBottomSheetEvent extends AuthEvent{

}