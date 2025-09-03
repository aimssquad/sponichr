import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/bloc/attendanceBloc/attendanceBloc.dart';
import 'package:swc/bloc/authBloc/authBloc.dart';
import 'package:swc/bloc/homeBloc/homeBloc.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/bloc/profileBloc/profileBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/services/jeo_fence.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/custom_drawer.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/attendance/attendance.dart';
import 'package:swc/view/home/widgets/birthday_popup.dart';
import 'package:swc/view/home/widgets/home_searchbar.dart';
import 'package:swc/view/leave/leave_list.dart';
import 'package:swc/view/profile/profile_page.dart';


class Home extends StatelessWidget {
  //final EmployeeLoginDataModel authenticateData;
  Home({Key? key,
    //required this.authenticateData
  }): super(key: key);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return
      BlocConsumer<HomeBloc, HomeState>(
      listener: (context,state){

        if(state is HomeErrorState){
          Utils.showGenericToast(state.msg, Colors.red);
        }
        if(state is LogoutPopupState){
          showDialog(
              context: context,
              builder: (context){
                return  AlertDialog(
                  content: const Text(logoutPopupMsg),
                  actions: [
                    InkWell(
                      child: const Text(logoutPopupNoButton),
                      onTap: (){
                        Navigator.pop(context);
                        context.read<HomeBloc>().add(GetHomeDataEvent());
                      },
                    ),
                    SizedBox(width: 20.w,),

                    InkWell(
                      child: const Text(logoutPopupYesButton,style: TextStyle(color: primaryColor2),),
                      onTap: (){
                        Navigator.pop(context);
                        context.read<HomeBloc>().add(UserLogOutEvent());
                        context.read<AuthBloc>().add(AuthCheckAndRefreshEvent());
                      },
                    )
                  ],
                );
              }
          );
        }
        if(state is GeofenceEnterState){
          showDialog(
              context: context,
              builder: (context){
                return AlertDialog(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Attendance Taken Successfully'),
                      Text('Entry Time\n${DateTime.now().hour} : ${DateTime.now().minute} : ${DateTime.now().second}', style: TextStyle(fontSize: 20.sp),)
                    ],
                  ),
                );
              }
          );
        }
        if(state is ShowEmployeeBirthdayPopups){
          if(state.employeeBirthdayData.data!.isEmpty){

          }else{
            for(int i=0;i< state.employeeBirthdayData.data!.length; i++){
              showDialog(
                context: context,
                builder: (context) => BirthdayPopup(
                  name: '${state.employeeBirthdayData.data![i].empFname} ${state.employeeBirthdayData.data![i].empMname} ${state.employeeBirthdayData.data![i].empLname}',
                  designation: '${state.employeeBirthdayData.data![i].empDesignation}',
                  imageUrl: '${state.employeeBirthdayData.data![i].empImage}',
                  phone: '${state.employeeBirthdayData.data![i].empPsPhone}',
                ),
              );
            }
          }
        }

        if(state is GeofenceExitState){
          showDialog(
              context: context,
              builder: (context){
                return AlertDialog(
                  content: Column(
                    children: [
                      Text('Attendance Taken Successfully'),
                      Text('Exit Time\n${DateTime.now().hour} : ${DateTime.now().minute} : ${DateTime.now().second}', style: TextStyle(fontSize: 20.sp),)
                    ],
                  ),
                );
              }
          );
        }

      },
        builder: (context,state){
        if(state is HomeDataState){
          return Scaffold(
            resizeToAvoidBottomInset: false,
            key: _scaffoldKey,
            backgroundColor: homeScreenBgColor,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              /*leading:IconButton(
                onPressed: (){
                  if (_scaffoldKey.currentState != null) {
                    _scaffoldKey.currentState!.openDrawer();
                  }
                },
                icon: Utils.showIcon(ImageAsset.drawerIcon, 14.h, Colors.white, 35.h,35.h),
              ),*/
              title: Image(image: AssetImage(ImageAsset.mainLogo),height: 120.h,),
              titleSpacing: 5.w,
              actions: [
                IconButton(
                    onPressed: (){},
                    icon: Utils.showIcon(ImageAsset.notificationIcon, 20.h, Colors.white,35.h,35.h)),

                IconButton(
                  onPressed: (){
                    if (_scaffoldKey.currentState != null) {
                      _scaffoldKey.currentState!.openEndDrawer();
                    }
                  },
                  icon: Utils.showIcon(ImageAsset.drawerIcon, 14.h, Colors.white, 35.h,35.h),
                ),
              ],
            ),

            endDrawer: CustomDrawer(
              drawerContents: [
                SizedBox(
                  height: 250.h,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ClipOval(
                        child: Image.network(
                          '$imageBaseUrl${state.employeeLoginData.data!.empImage!}',
                          width: 120.h,
                          height: 120.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                                height:120.h,
                                width: 120.h,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey,width: .5)
                                ),
                                child: Icon(Icons.person, size: 100.h)); // Fallback icon
                          },
                        ),
                      ),
                      SizedBox(height: 10.h,),
                      Text('${state.employeeLoginData.data!.empFname!} ${state.employeeLoginData.data!.empMname!} ${state.employeeLoginData.data!.empLname}',style: TextStyle(color: Colors.black,fontSize: 14.sp)),
                      Text('${state.employeeLoginData.data!.empDesignation} - EC( ${state.employeeLoginData.data!.empCode!} )',style: TextStyle(color: Colors.grey,fontSize: 14.sp),)
                    ],
                  ),
                ),
                const Divider(color: Colors.grey,indent: 15,endIndent: 15,thickness: .5,),

                // profile
                ListTile(
                  onTap: (){
                    Navigator.pop(context);
                    //Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfilePage(employeeData: authenticateData)));
                    Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<ProfileBloc>()..add(GetProfileUserLoginDataEvent()),child:const ProfilePage()))).then((_){
                      print('back:');
                      context.read<HomeBloc>().add(GetHomeDataEvent());
                    });

                  },
                  dense: true,
                  leading: Utils.showIcon(ImageAsset.profileIcon, 16.h, Colors.white, 24.h, 25.w),
                  title: Text(profile,style: TextStyle(fontSize: 15.sp,color: primaryColor1),),
                ),

                // logout
                ListTile(
                  onTap: (){
                    Navigator.pop(context);
                    context.read<HomeBloc>().add(UserLogoutPopupEvent());
                  },
                  leading: Utils.showIcon(ImageAsset.logoutIcon, 16.h, Colors.white, 24.h, 25.w),
                  title: Text(logout,style: TextStyle(fontSize: 15.sp,color: primaryColor1),),
                  dense: true,
                ),
              ],
            ),

            body: Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Stack(
                alignment: AlignmentDirectional.bottomStart,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(40.r),topRight: Radius.circular(40.r)),
                        color: Colors.white54
                    ),
                    child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(height: 20.h,),
                                const HomeSearchbar(),
                                SizedBox(height: 25.h,),
                                // menu items
                                SizedBox(
                                  height: (((state.homeMenuData.data!.length/2).round())*90.h)+100.h,
                                  //color: Colors.red,
                                  child: GridView.builder(
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, // Number of columns
                                      crossAxisSpacing: 1,
                                      mainAxisSpacing: 1,
                                      childAspectRatio: 1.8,
                                      //mainAxisExtent: 120// Adjust item size
                                    ),
                                    itemCount: state.homeMenuData.data!.length,
                                    itemBuilder: (context,index){
                                      return state.homeMenuData.data![index].status=='active'?
                                      Padding(
                                        padding: const EdgeInsets.only(left: 5),
                                        child: InkWell(
                                          onTap: (){
                                            switch(state.homeMenuData.data![index].identifier){
                                              case '':
                                                break;

                                              case 'leave_management':
                                                Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<LeaveBloc>()..add(GetLeaveListDataEvent(data: {})),child:const LeaveList())));
                                                break;

                                              case 'attendance_regularization':
                                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>const Attendance()));
                                                Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<AttendanceBloc>()..add(AttendanceStatusCheckEvent())..add(BreakStatusCheckEvent())..add(AttendanceListGetEvent()),child:const Attendance())));
                                                break;

                                              case '':
                                                break;

                                              case '':
                                                break;

                                              case '':
                                                break;

                                              default:
                                                break;
                                            }

                                          },
                                          child: Stack(
                                            children: [
                                              Container(
                                                height: 100.h,
                                                width: 190.w,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(6.r),
                                                  color: primaryColor1,
                                                ),
                                              ),
                                              Positioned(
                                                left: 2.w,
                                                child: Container(
                                                  height: 101.h,
                                                  width: 190.w,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(6.r),
                                                    color: Colors.white,
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Utils.showIconFromNetwork('$imageBaseUrl${state.homeMenuData.data![index].image}',35.h, Colors.transparent, 45.h, 45.w,12.r),
                                                        SizedBox(height: 5.h,),
                                                        Text(state.homeMenuData.data![index].menuName!,style: TextStyle(fontSize: 14.sp,overflow: TextOverflow.ellipsis),)
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ):null;
                                    },
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                  ),
                  Utils.showFooter(70.h, 200.w, 8.sp)
                ],
              ),
            ),

          );
        }
        return Utils.appLoaderWithBg(context);
        }
    );

  }
}
