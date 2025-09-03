part of 'profileBloc.dart';
abstract class ProfileState{

  const ProfileState();
}

class ProfileLoadingState extends ProfileState{

}

class InItProfileState extends ProfileState{
  final EmployeeLoginDataModel userLoginData;
  final bool showBottomSheetvalue;
  final XFile? imageData;
  final bool? loader;
  InItProfileState({
    required this.userLoginData,
    required this.showBottomSheetvalue,
    required this.imageData,
    this.loader
});

}

// success state
class ProfileSuccessState extends ProfileState{
  final String msg;
  ProfileSuccessState({
    required this.msg
});
}

// error state
class ProfileErrorState extends ProfileState{
  final String msg;
  ProfileErrorState({
    required this.msg
  });
}

