
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swc/const%20/local_storage_keys.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/auth_model/employee_login_data.dart';
import 'package:swc/repository/auth_repo/auth_repository.dart';
import 'package:swc/services/local_storage.dart';
import 'package:swc/utils/utils.dart';
part 'authEvent.dart';
part 'authState.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>{
  AuthBloc(): super(InitAuthState()){
    on<AuthCheckAndRefreshEvent>(_onAuthCheckAndRefresh);
    on<UserLoginEvent>(_onUserLogin);
    on<GetUserLoginDataEvent>(_onGetUserLoginData);
    on<ShowBottomSheetEvent>(_onShowBottomSheet, transformer: sequential());
    add(AuthCheckAndRefreshEvent());
  }

  Timer? _timer;
  bool showBottomSheet = false;

  EmployeeLoginDataModel? employeeLoginDataModel;

// auth check and refresh
  Future<void> _onAuthCheckAndRefresh( AuthCheckAndRefreshEvent event, emit)async {
    emit(AuthLoadingState());
    await Future.delayed(const Duration(seconds: 2));
    bool user=await LocalStorage.getExistingUser();
    if(user){
      emit(AuthenticatedState());
      //add(GetUserLoginDataEvent());
    }
    else{
      emit(UnAuthenticatedState());
    }

  }

  // fetch user login data
  Future<void> _onGetUserLoginData(GetUserLoginDataEvent event, emit)async{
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
        emit(AuthenticatedState());
      }else{
        emit(AuthErrorState(msg: responseData['message']));
      }
    }catch(e){
      emit(AuthErrorState(msg: e.toString()));
    }
  }

// user login
  Future<void> _onUserLogin(UserLoginEvent event, emit)async{
    emit(AuthLoadingState());
    try{
      Map<String, dynamic> postData={
        'email': event.email,
        'password': event.password
      };
      Map<String,dynamic> responseData=await AuthRepository.getUserLoginData(userLogin,postData);
      if(responseData['flag']==1){
        await LocalStorage.setExistingUser();
        await LocalStorage.setStringToLocal(userEmail, event.email);
        await LocalStorage.setStringToLocal(userPassword, event.password);
        employeeLoginDataModel= EmployeeLoginDataModel.fromJson(responseData);
        await LocalStorage.setStringToLocal(userToken, employeeLoginDataModel!.token.toString());

        print('model data: ${employeeLoginDataModel!.data!.email}');
        emit(AuthSuccessState(msg: 'Login Successful!'));
        emit(AuthenticatedState());
      }else{
        emit(AuthErrorState(msg: responseData['message']));
      }
    }catch(e){
      emit(AuthErrorState(msg: e.toString()));
    }

  }

  // on show bottom sheet
Future<void> _onShowBottomSheet(ShowBottomSheetEvent event, emit)async{
    emit(ShowBottomSheetState());
}



}