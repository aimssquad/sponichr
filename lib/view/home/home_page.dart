import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/bloc/authBloc/authBloc.dart';
import 'package:swc/bloc/homePageBloc/homePageBloc.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/data_model/auth_model/employee_login_data.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/home/widgets/home.dart';


class HomePage extends StatelessWidget {
  //final EmployeeLoginDataModel authenticateData;
  const HomePage({
    Key? key,
    //required this.authenticateData
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers:[
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => HomePageBloc()),
        BlocProvider(create: (context) => LeaveBloc()),
    ],
      child: BlocConsumer<HomePageBloc, HomePageState>(
        listener: (context,state){},
        builder: (context,state){
          return  Home();
        },
      )
    );
  }
}
