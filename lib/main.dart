import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:swc/bloc/attendanceBloc/attendanceBloc.dart';
import 'package:swc/bloc/authBloc/authBloc.dart';
import 'package:swc/bloc/homeBloc/homeBloc.dart';
import 'package:swc/bloc/homePageBloc/homePageBloc.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/bloc/profileBloc/profileBloc.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/view/splash_screen/splash_screen.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:const Size(428, 926),
      builder: (_,child){
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => AuthBloc()),
            BlocProvider(create: (context) => ProfileBloc()),
            BlocProvider(create: (context) => HomePageBloc()),
            BlocProvider(create: (context) => HomeBloc()),
            BlocProvider(create: (context) => LeaveBloc()),
            BlocProvider(create: (context) => AttendanceBloc()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: primaryColor1),
              textTheme: GoogleFonts.poppinsTextTheme(),
            ),
            title: 'SponicHR',
            home: const SplashScreen(),
          ),
        );
      },
    );
  }
}

