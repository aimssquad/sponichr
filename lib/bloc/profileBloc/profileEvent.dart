part of 'profileBloc.dart';
abstract class ProfileEvent{

  const ProfileEvent();
}

// change show bottom sheet value event
class ChangeShowBottomSheetValueEvent extends ProfileEvent{
  final bool value;
  ChangeShowBottomSheetValueEvent({
    required this.value
});
}

// capture image show in bottomsheet event
class ShowCaptureImageInBottomSheetEvent extends ProfileEvent{
  final XFile? imageData;
  ShowCaptureImageInBottomSheetEvent({
    required this.imageData
});
}

// bottom sheet change image event
class BottomSheetChangeImageEvent extends ProfileEvent{

}

// channge profile image event
class ChangeUserProfileImageEvent extends ProfileEvent{
  final XFile file;
  final String key;
  ChangeUserProfileImageEvent({
    required this.file,
    required this.key
});
}

// get user login data event
class GetProfileUserLoginDataEvent extends ProfileEvent{

}