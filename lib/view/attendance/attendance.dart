import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:swc/bloc/attendanceBloc/attendanceBloc.dart';
import 'package:swc/services/location.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/attendance/attendance_record.dart';


class Attendance extends StatefulWidget {
  const Attendance({super.key});

  @override
  State<Attendance> createState() => _AttendanceState();
}

class _AttendanceState extends State<Attendance> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state){
        if(state is AttendanceLoadingState){
         Utils.appLoaderWithBg(context);
        }
        if(state is AttendanceErrorState){
          Utils.showGenericToast(state.msg, Colors.red);
        }
        if(state is AttendanceSuccessState){
          Utils.showGenericToast(state.msg, Colors.green);
        }
      },
      builder: (context, state){
        print('Attendance states: $state');
        if(state is AttendanceLoadingState){
          return Utils.appLoader(context);
        }
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 280.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30.r), bottomRight: Radius.circular(30.r)),
                    color: primaryColor1
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 60.h,),
                    // icons
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white
                            ),
                            child: Image.asset(ImageAsset.attendanceHomeIcon,height: 30.h,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white
                                ),
                                child: Icon(Icons.person,color: primaryColor1,size: 29.h,),
                              ),
                              SizedBox(width: 10.w,),
                              Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white
                                ),
                                child: Image.asset(ImageAsset.attendanceNotificationIcon,height: 30.h,),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    // title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 0.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Today, ${DateFormat('d MMMM yyyy').format(DateTime.now())}',style: TextStyle(color: Colors.white,fontSize: 25.sp, fontWeight: FontWeight.w600,decoration: TextDecoration.none),)
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h,),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Clock In',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Text(context.read<AttendanceBloc>().todayClockIn! ?context.read<AttendanceBloc>().attendanceStatus!.data!.first.timeIn.toString():'00:00:00',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 25.sp)),
                              SizedBox(height: 5.h,),
                              Text('Total Break Time:',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 14.sp))
                            ],
                          ),

                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('Working Time',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Text(context.read<AttendanceBloc>().attendanceStatus!.data!.isEmpty ||context.read<AttendanceBloc>().attendanceStatus!.data!.first.dutyHours!.isEmpty?'00:00:00':context.read<AttendanceBloc>().attendanceStatus!.data!.first.dutyHours.toString(),style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 25.sp)),
                              SizedBox(height: 5.h,),
                              Text('00:00:00',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 25.sp))
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: context.read<AttendanceBloc>().todayClockOut!?
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Your day already completed', style: TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.w600,decoration: TextDecoration.none),)
                            ],
                          )
                          :Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                            GestureDetector(
                             onTap: ()async{
                               context.read<AttendanceBloc>().add(BreakStartEndEvent());
                               await Future.delayed(const Duration(seconds: 2));
                               context.read<AttendanceBloc>().add(BreakStatusCheckEvent());
                             },
                            child: Container(
                              height: 28.h,
                              width: 90.w,
                              decoration:BoxDecoration(
                                  borderRadius: BorderRadius.circular(25.r),
                                  color: Colors.white
                              ),
                              child: Center(child: Text(context.read<AttendanceBloc>().breakStatusCheckData==null||context.read<AttendanceBloc>().breakStatusCheckData!.data!.isEmpty || context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.breakTimeStart!.isEmpty || (context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.breakTimeStart!.isNotEmpty && context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.breakTimeEnd!.isNotEmpty)?'Break Start':'Break End',style: TextStyle(fontSize: 12.sp,color: Colors.orange,fontWeight: FontWeight.w600,decoration: TextDecoration.none),)),
                            ),
                          ),
                          GestureDetector(
                            onTap: ()async{
                              context.read<AttendanceBloc>().add(AttendanceClockInClockOutEvent());
                            },
                            child: Container(
                              height: 28.h,
                              width: 90.w,
                              decoration:BoxDecoration(
                                  borderRadius: BorderRadius.circular(25.r),
                                  color: Colors.white
                              ),
                              child: Center(child: Text(context.read<AttendanceBloc>().todayClockIn! ?'Clock Out':'Clock In',style: TextStyle(fontSize: 12.sp,color: Colors.orange,fontWeight: FontWeight.w600,decoration: TextDecoration.none),)),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 30.h,),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Previous Attendance',style: TextStyle(color: primaryColor1,fontSize: 20.sp,fontWeight: FontWeight.w600,decoration: TextDecoration.none),),
                    GestureDetector(
                        onTap: (){
                          context.read<AttendanceBloc>().startDate=DateTime.now().subtract(const Duration(days: 30));
                          Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<AttendanceBloc>()..add(AttendanceListGetEvent()),child:const AttendanceRecord())));
                        },
                        child: Text('See All',style: TextStyle(color: primaryColor1,fontSize: 12.sp,fontWeight: FontWeight.w600,decoration: TextDecoration.none),))
                  ],
                ),
              ),

              SizedBox(
                height: 570.h,
                child: context.read<AttendanceBloc>().attendanceListData==null||context.read<AttendanceBloc>().attendanceListData!.data!.isEmpty? Center(
                  child: Text('No Data', style: TextStyle(fontSize: 20.sp,color: Colors.black,decoration: TextDecoration.none),),
                ):ListView.builder(
                  itemCount: context.read<AttendanceBloc>().attendanceListData?.data!.length,
                  itemBuilder: (context,index){
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 8.h),
                      child: Container(
                        //height: 100.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(color: Colors.grey,width: .5),
                            color: primaryColor2.withOpacity(.1)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            // title
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 5.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(DateFormat('d MMMM yyyy').format(DateTime.parse(context.read<AttendanceBloc>().attendanceListData!.data![index].date!)), style: TextStyle(color: primaryColor1, fontWeight: FontWeight.w700, fontSize: 18.sp,decoration: TextDecoration.none,height: 1),),
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5.r),
                                        color: context.read<AttendanceBloc>().attendanceListData!.data![index].dutyHours!.isEmpty?Colors.orange:primaryColor1
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 5.h),
                                      child: Center(
                                        child: Text(context.read<AttendanceBloc>().attendanceListData!.data![index].dutyHours!.isEmpty?'Absent':'Present',style: TextStyle(color: Colors.white,decoration: TextDecoration.none,fontSize: 10.sp),),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),

                            // content
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 10.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Clock In',style: TextStyle(color: primaryColor1,decoration: TextDecoration.none,fontSize: 14.sp),),
                                      SizedBox(height: 5.h,),
                                      Text(context.read<AttendanceBloc>().attendanceListData!.data![index].timeIn!,style: TextStyle(color: primaryColor1,fontWeight:FontWeight.w900,decoration: TextDecoration.none,fontSize: 20.sp)),
                                      SizedBox(height: 5.h,),
                                      Text('Total Break Time:',style: TextStyle(color: primaryColor1,decoration: TextDecoration.none,fontSize: 14.sp))
                                    ],
                                  ),

                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text('Working Time',style: TextStyle(color: primaryColor1,decoration: TextDecoration.none,fontSize: 14.sp),),
                                      SizedBox(height: 5.h,),
                                      Text(context.read<AttendanceBloc>().attendanceListData!.data![index].dutyHours!.isEmpty?'00:00:00':context.read<AttendanceBloc>().attendanceListData!.data![index].dutyHours!,style: TextStyle(color: primaryColor1,fontWeight:FontWeight.w900,decoration: TextDecoration.none,fontSize: 20.sp)),
                                      SizedBox(height: 5.h,),
                                      Text(context.read<AttendanceBloc>().breakStatusCheckData==null||context.read<AttendanceBloc>().breakStatusCheckData!.data!.isEmpty || context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.totalBreakTime!.isEmpty?'00:00:00': context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.totalBreakTime!,style: TextStyle(color: primaryColor1,fontWeight:FontWeight.w900,decoration: TextDecoration.none,fontSize: 20.sp))
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
