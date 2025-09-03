import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:swc/const%20/local_storage_keys.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/auth_model/employee_login_data.dart';
import 'package:swc/repository/auth_repo/auth_repository.dart';
import 'package:swc/services/local_storage.dart';


part 'profileEvent.dart';
part 'profileState.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState>{
  bool showBottomSheet=false;
  XFile? imageData;
  EmployeeLoginDataModel? employeeLoginDataModel;

  ProfileBloc(): super(ProfileLoadingState()){
      on<ChangeShowBottomSheetValueEvent>(_onChangeShowBottomSheetValue);
      on<ShowCaptureImageInBottomSheetEvent>(_onShowCaptureImageInBottomSheet);
      on<BottomSheetChangeImageEvent>(_onBottomSheetChangeImage);
      on<ChangeUserProfileImageEvent>(_onChangeUserProfileImage);
      on<GetProfileUserLoginDataEvent>(_onGetUserLoginData);
  }


  Future<void> _onGetUserLoginData(GetProfileUserLoginDataEvent event, emit)async{
    final String? email=await LocalStorage.getStringFromLocal(userEmail);
    final String? password=await LocalStorage.getStringFromLocal(userPassword);
    try{
      Map<String, dynamic> postData={
        'email': email,
        'password': password
      };
      Map<String,dynamic> responseData=await AuthRepository.getUserLoginData(userLogin,postData);
      if(responseData['flag']==1){
        employeeLoginDataModel= EmployeeLoginDataModel.fromJson(responseData);
        emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: false,imageData: null ));
      }else{
        emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: false,imageData: null ));
        emit(ProfileErrorState(msg: imageUploadError));

      }
    }catch(e){
      emit(ProfileErrorState(msg: e.toString()));
    }
  }


  Future<void> _onChangeShowBottomSheetValue(ChangeShowBottomSheetValueEvent event, emit)async{
    emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: event.value, imageData: null));
  }

  Future<void> _onShowCaptureImageInBottomSheet(ShowCaptureImageInBottomSheetEvent event, emit)async{
    emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: true, imageData: event.imageData));
  }

  Future<void> _onBottomSheetChangeImage(BottomSheetChangeImageEvent event, emit)async{
    emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: true, imageData: null));
  }
  
  Future<void> _onChangeUserProfileImage(ChangeUserProfileImageEvent event, emit)async{
    emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: false, imageData: null, loader: true));
    try{
      var response= await AuthRepository.uploadUserProfileImage(uploadImageUrl, event.file, event.key);
      if(response['status']==200){
        print('inside:');
        emit(ProfileSuccessState(msg: response['message']));
        add(GetProfileUserLoginDataEvent());
        //emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: false, imageData: null, loader: false));
      }
      else{
        emit(InItProfileState(userLoginData:employeeLoginDataModel!,showBottomSheetvalue: false, imageData: null, loader: false));
        emit(ProfileErrorState(msg: response['message']));
      }
      
    }catch(e){
      emit(ProfileErrorState(msg: e.toString()));
    }
    
  }


}