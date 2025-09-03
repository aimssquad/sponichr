part of 'authBloc.dart';


abstract class AuthState {

  const AuthState();
}

// init auth state
class InitAuthState extends AuthState{

}

// auth loading state
class AuthLoadingState extends AuthState{

}

// unauthenticated state
class UnAuthenticatedState extends AuthState{

}

// auth error state
class AuthErrorState extends AuthState{
  final String msg;
  AuthErrorState({
    required this.msg
});
}

// auth success state
class AuthSuccessState extends AuthState{
  final msg;
  AuthSuccessState({
    required this.msg
});
}

//authenticated state
class AuthenticatedState extends AuthState{
  //final EmployeeLoginDataModel authenticateData;
  AuthenticatedState();

}

// show bottom sheet state
class ShowBottomSheetState extends AuthState{

}