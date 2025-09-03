import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swc/bloc/authBloc/authBloc.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/Authentication/login/login.dart';
import 'package:swc/view/home/home_page.dart';


class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state){
        if(state is AuthErrorState){
          Utils.showGenericToast(state.msg, Colors.red);
        }
        if(state is AuthSuccessState){
          Utils.showGenericToast(state.msg, Colors.green);
        }
        },
      builder: (context,state){
        if(state is AuthLoadingState){
          return Utils.appLoaderWithBg(context);
        }
        if(state is AuthenticatedState){
          return  const HomePage();
        }
        return const LogIn();

      },
    );
  }
}
