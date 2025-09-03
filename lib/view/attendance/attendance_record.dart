import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:swc/bloc/attendanceBloc/attendanceBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';


class AttendanceRecord extends StatefulWidget {
  const AttendanceRecord({super.key});

  @override
  State<AttendanceRecord> createState() => _AttendanceRecordState();
}

class _AttendanceRecordState extends State<AttendanceRecord> {
  DateTime startDate=DateTime.now().subtract(const Duration(days: 30));
  DateTime endDate = DateTime.now();

  Widget _buildDateFilter() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'From Date',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        decoration: TextDecoration.none
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildDateSelector(DateFormat('d MMMM yyyy').format(context.read<AttendanceBloc>().startDate), context.read<AttendanceBloc>().startDate, (date) {
                      setState(() {
                        context.read<AttendanceBloc>().startDate = date;
                      });
                      context.read<AttendanceBloc>().add(AttendanceListGetEvent());
                    }),
                  ],
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'To Date',
                      style: TextStyle(
                        color: Colors.white,
                          fontSize: 14.sp,
                          decoration: TextDecoration.none
                      ),
                    ),
                    SizedBox(height: 8.h),
                    _buildDateSelector(DateFormat('d MMMM yyyy').format(context.read<AttendanceBloc>().endDate), context.read<AttendanceBloc>().endDate, (date) {
                      setState(() {
                        context.read<AttendanceBloc>().endDate = date;
                      });
                      context.read<AttendanceBloc>().add(AttendanceListGetEvent());
                    }),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector(String text, DateTime date, Function(DateTime) onDateSelected) {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: Color(0xFF1E3A8A),
                  onPrimary: Colors.white,
                  surface: Colors.white,
                  onSurface: Colors.black,
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          onDateSelected(picked);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                color: primaryColor1,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none
              ),
            ),
            Image.asset(ImageAsset.calenderIcon1,color: primaryColor1,height: 20.h,)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state){

      },
      builder: (context,state){
        if(state is AttendanceLoadingState) {
          Utils.appLoader(context);
        }
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 250.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30.r), bottomRight: Radius.circular(30.r)),
                    color: primaryColor1
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h,),
                    // icons
                    Padding(
                      padding: EdgeInsets.only(right: 15.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              BackButton(
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                color: Colors.white,
                              ),
                              Text('Attendance',style: TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.w600,decoration: TextDecoration.none),)
                            ],
                          ),
                          Container(
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Icon(Icons.home_outlined,color: primaryColor1,size: 22.h,),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    // title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w,vertical: 0.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Total Attendance',style: TextStyle(color: Colors.white,fontSize: 18.sp, fontWeight: FontWeight.w600,decoration: TextDecoration.none),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(width:100.w,child: Divider(color: Colors.white,thickness: 1,)),
                              SizedBox(width: 10.w,),
                              Container(
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Center(
                                    child: Text('22',style: TextStyle(color: primaryColor1,fontWeight: FontWeight.w600,fontSize: 16.sp,decoration: TextDecoration.none),),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h,),
                    _buildDateFilter()
                  ],
                ),
              ),
              //SizedBox(height: 30.h,),

              SizedBox(
                height: 650.h,
                child: context.read<AttendanceBloc>().attendanceListData!.data!.isEmpty?Center(
                  child: Text('No Data', style: TextStyle(fontSize: 20.sp,color: Colors.black,decoration: TextDecoration.none),),
                ):ListView.builder(
                  itemCount: context.read<AttendanceBloc>().attendanceListData!.data!.length,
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
                                      Text(context.read<AttendanceBloc>().breakStatusCheckData!.data!.isEmpty || context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.totalBreakTime!.isEmpty?'00:00:00': context.read<AttendanceBloc>().breakStatusCheckData!.data!.first.totalBreakTime!,style: TextStyle(color: primaryColor1,fontWeight:FontWeight.w900,decoration: TextDecoration.none,fontSize: 20.sp))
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
