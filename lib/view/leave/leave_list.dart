import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/leave/holiday_list.dart';
import 'package:swc/view/leave/leave_apply.dart';
import 'package:swc/view/leave/leave_balance.dart';


class LeaveList extends StatelessWidget {
  const LeaveList({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color>? getLeveStatusColor(String status){
      if(status == 'APPROVED') {
        return [leaveGreen, leaveGreenLight];
      }
      else if(status =='NOT APPROVED'){
        return [Colors.red, Colors.red.withOpacity(.1)];
      }
      else{
        return [leaveYellow, leaveYellowLight];
      }
    }

    List<Color>? getLeaveTypeColor(int id){
      if(id == 28){
        return [leaveGreen, leaveGreenLight];
      }else if(id == 29){
        return [leavePurple, leavePurpleLight];
      }else if(id == 30){
        return [leaveOrange, leaveOrangeLight];
      }else if(id == 31){
        return [leaveBlue, Colors.blue.withOpacity(.1)];

      }else{

      }
    }

    String formatDate(String date) {
      DateTime parsedDate = DateTime.parse(date);
      return DateFormat("dd MMM, yyyy").format(parsedDate);
    }
    return BlocProvider(
      create: (context) => LeaveBloc()..add(GetLeaveListDataEvent(data: {})),
      child: BlocConsumer<LeaveBloc, LeaveState>(
          listener: (context, state){

          },

        builder: (context,state){

            if(state is LeaveListDataState){
              return Scaffold(
                backgroundColor: Colors.white.withOpacity(.9),
                appBar: AppBar(
                  backgroundColor: homeScreenBgColor,
                  leading: BackButton(
                    color: Colors.black,
                    onPressed: (){
                      Navigator.pop(context);
                    },
                  ),
                  title: Text(leave,style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w600),),
                  actions: [
                    InkWell(
                      onTap: (){
                        //Navigator.push(context, MaterialPageRoute(builder: (context)=>const LeaveBalance()));
                        Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<LeaveBloc>()..add(GetLeaveBalanceEvent()),child:const LeaveBalance()))).then((value){
                          context.read<LeaveBloc>().add(GetLeaveListDataEvent(data: {}));
                        });

                      },
                      child: Container(
                        height: 30.h,
                        width: 125.w,
                        decoration: BoxDecoration(
                            color: primaryOrange,
                            borderRadius: BorderRadius.circular(4.r)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(Icons.visibility_outlined,color: Colors.white,size: 16.h,),
                            Text(leaveBalance,style: TextStyle(color: Colors.white,fontSize: 12.sp,fontWeight: FontWeight.w600),)
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w,),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<LeaveBloc>()..add(GetHolidayListEvent()),child:const HolidayList()))).then((value){
                          context.read<LeaveBloc>().add(GetLeaveListDataEvent(data: {}));
                        });
                      },
                        child: Image(image: AssetImage(ImageAsset.calenderIcon1),height: 25.h,width: 25.w,)),
                    SizedBox(width: 20.w,),
                  ],
                ),
                floatingActionButton: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      child: CircleAvatar(radius: 25.r,backgroundColor: primaryColor1,
                        child: const Center(
                          child: Icon(Icons.file_download_outlined,color: Colors.white,),
                        ),
                      ),
                    ),

                    SizedBox(height: 5.h,),

                    InkWell(
                      onTap: (){
                        /*Navigator.push(context, MaterialPageRoute(builder: (ctx)=> BlocProvider.value(value:context.read<LeaveBloc>()..add(InitialLeaveApplyEvent()),child:LeaveApply(totalLeaveBalance: '${state.leaveListData.totalLeave}',)))).then((value){
                          context.read<LeaveBloc>().add(GetLeaveListDataEvent(data: {}));
                        });*/
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> LeaveApply(totalLeaveBalance: '${state.leaveListData.totalLeave}',))).then((value){
                          context.read<LeaveBloc>().add(GetLeaveListDataEvent(data: {}));
                        });
                      },
                      child: CircleAvatar(radius: 25.r,backgroundColor: primaryOrange,
                        child: const Center(
                          child: Icon(Icons.add,color: Colors.white,),
                        ),
                      ),
                    ),
                  ],
                ),
                body: SingleChildScrollView(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // filter box
                          Card(
                            color: Colors.white,
                            elevation: 0,
                            child: Container(
                              width: 388.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: Colors.white
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(totalLeaveBalance,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                        SizedBox(width: 170.w,child: Divider(color: Colors.grey.withOpacity(.5),)),
                                        Container(
                                          decoration: BoxDecoration(shape: BoxShape.circle,color: Colors.grey.withOpacity(.3)),
                                          child:  Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text(state.leaveListData.totalLeave.toString(),style: TextStyle(fontSize: 14.sp,color: primaryPurple),),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 5.h,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        //from date
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(fromDate,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                            SizedBox(height: 5.h,),
                                            Container(
                                              height: 45.h,
                                              width: 164.w,
                                              decoration: BoxDecoration(
                                               borderRadius: BorderRadius.circular(6.r),
                                                border: Border.all(color: Colors.grey, width: .5)
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(context.read<LeaveBloc>().filterStartDate,style: TextStyle(color: Colors.black,fontSize: 14.sp),),
                                                    InkWell(
                                                      onTap: ()async{
                                                        Utils.pickDate(context).then((date){
                                                          print('picked date:: ${date}');
                                                          date!=null?context.read<LeaveBloc>().add(ChangeFilterStartDateEvent(startDate: DateFormat("dd MMM, yyyy").format(date),rawStartDate: date.toString())):null;
                                                        });

                                                      },
                                                        child: Image(image: AssetImage(ImageAsset.calenderIcon2),height: 20.h,width: 20.w,color: Colors.black,)),
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),

                                        //to date
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(toDate,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                            SizedBox(height: 5.h,),
                                            Container(
                                              height: 45.h,
                                              width: 164.w,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(6.r),
                                                  border: Border.all(color: Colors.grey, width: .5)
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(context.read<LeaveBloc>().filterEndDate,style: TextStyle(color: Colors.black,fontSize: 14.sp),),
                                                    InkWell(
                                                      onTap: ()async{
                                                        Utils.pickDate(context).then((date){
                                                          print('picked date:: ${date}');
                                                          date!=null?context.read<LeaveBloc>().add(ChangeFilterEndDateEvent(endDate: DateFormat("dd MMM, yyyy").format(date), rawEndDate: date.toString())):null;
                                                        });

                                                      },
                                                        child: Image(image: AssetImage(ImageAsset.calenderIcon2),height: 20.h,width: 20.w,color: Colors.black,)),
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 5.h,)
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h,),
                          state.leaveListData.data!.isEmpty?
                              SizedBox(
                                height: 200.h,
                                child: Center(
                                  child: Image(image: AssetImage(ImageAsset.noDataFoundIcon),height: 60.h,width: 60.w,),
                                ),
                              ):
                              SizedBox(
                                height: 650.h,
                                child: ListView.builder(
                                  itemCount: state.leaveListData.data!.length,
                                  itemBuilder: (context,index){
                                    return Card(
                                        color: Colors.white,
                                        elevation: 0,
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Container(
                                          width: 388.w,
                                          decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8.r),
                                          color: Colors.white),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text('${formatDate(state.leaveListData.data![index].fromDate!.toString())} - ${formatDate(state.leaveListData.data![index].toDate!.toString())}',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 14.sp),),
                                                    Text('${state.leaveListData.data![index].noOfLeave!}.00 Day(s)',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 14.sp),),
                                                  ],
                                                ),

                                                SizedBox(height: 15.h,),

                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: 180.w,
                                                      //color: Colors.red,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(status,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                                          Container(
                                                            width: 80.w,
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(100.r),
                                                                color: getLeveStatusColor(state.leaveListData.data![index].status!)![1]
                                                            ),
                                                            child: Padding(
                                                              padding: const EdgeInsets.all(5.0),
                                                              child: Center(
                                                                child: Text(state.leaveListData.data![index].status!,style: TextStyle(fontSize: 8.sp, fontWeight: FontWeight.w600,color: getLeveStatusColor(state.leaveListData.data![index].status!)![0]),),
                                                              ),
                                                            ),
                                                          )

                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 10.w,),
                                                    SizedBox(
                                                      width: 180.w,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(docNo,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                                          Text(state.leaveListData.data![index].emid!,style: TextStyle(color: Colors.black,fontSize: 14.sp,),),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),

                                                SizedBox(height: 10.h,),

                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: 180.w,
                                                      //color: Colors.red,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(applicationDate,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                                          Text(formatDate(state.leaveListData.data![index].dateOfApply!.toString()),style: TextStyle(color: Colors.black,fontSize: 14.sp,),),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 10.w,),
                                                    SizedBox(
                                                      width: 180.w,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(leaveType,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                                          Container(
                                                            width: 80.w,
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(100.r),
                                                                color: getLeaveTypeColor(state.leaveListData.data![index].leaveType!.id!)![1]
                                                            ),
                                                            child: Padding(
                                                              padding: const EdgeInsets.all(5.0),
                                                              child: Center(
                                                                child: Text(state.leaveListData.data![index].leaveType!.leaveTypeName!,style: TextStyle(fontSize: 8.sp, fontWeight: FontWeight.w600,color: getLeaveTypeColor(state.leaveListData.data![index].leaveType!.id!)![0]),),
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),

                                                SizedBox(height: 10.h,),

                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: 380.w,
                                                      //color: Colors.red,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(lastActionBy,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                                          Text(state.leaveListData.data![index].updatedAt!.isNotEmpty?'${state.leaveListData.data![index].employeeName!} (${formatDate(state.leaveListData.data![index].updatedAt!)})': 'Still No Action',style: TextStyle(color: Colors.black,fontSize: 14.sp,),),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                    );
                                  },
                                ),
                              )
                              // Expansiontile design
                              /*Card(
                             child: Container(
                               width: 388.w,
                               height: state.leaveListData.data!.length*75.h,
                               child: ListView.builder(
                                 itemCount: state.leaveListData.data!.length,
                                 itemBuilder: (context, index){
                                   return Theme(
                                     data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                     child: ExpansionTile(
                                       iconColor: Colors.grey,
                                       title: Column(
                                           children: [
                                             // first row
                                             Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [

                                                 Column(
                                                   crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(applicationDate,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                    Text(state.leaveListData.data![index].dateOfApply!,style: TextStyle(color: Colors.grey,fontSize: 7.sp),)
                                                  ],
                                                 ),

                                                 Column(
                                                   crossAxisAlignment: CrossAxisAlignment.start,
                                                   children: [
                                                     Row(
                                                       children: [
                                                         Text('$leaveType - ',style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                         Container(
                                                           decoration: BoxDecoration(
                                                             borderRadius: BorderRadius.circular(100.r),
                                                             color: getLeaveTypeColor(state.leaveListData.data![index].leaveType!.id!)![1]
                                                           ),
                                                           child: Padding(
                                                             padding: const EdgeInsets.all(5.0),
                                                             child: Center(
                                                               child: Text(state.leaveListData.data![index].leaveType!.leaveTypeName!,style: TextStyle(fontSize: 6.sp,color: getLeaveTypeColor(state.leaveListData.data![index].leaveType!.id!)![0]),),
                                                             ),
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     Text('${state.leaveListData.data![index].fromDate} - ${state.leaveListData.data![index].toDate}',style: TextStyle(color: Colors.grey,fontSize: 7.sp),)
                                                   ],
                                                 )

                                               ],
                                             ),

                                             //second row
                                             Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [

                                                 Row(
                                                   crossAxisAlignment: CrossAxisAlignment.center,
                                                   children: [
                                                     Text('$status - ',style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                     Container(
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(100.r),
                                                         color: getLeveStatusColor(state.leaveListData.data![index].status!)![1]
                                                       ),
                                                       child: Padding(
                                                         padding: const EdgeInsets.all(5.0),
                                                         child: Center(
                                                           child: Text(state.leaveListData.data![index].status!,style: TextStyle(fontSize: 6.sp, color: getLeveStatusColor(state.leaveListData.data![index].status!)![0]),),
                                                         ),
                                                       ),
                                                     )
                                                   ],
                                                 ),

                                                 Row(
                                                   children: [
                                                     Text('$lastApplication -',style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                     Text(state.leaveListData.data![index].dateOfApply!,style: TextStyle(color: Colors.grey,fontSize: 8.sp),)
                                                   ],
                                                 ),

                                               ],
                                             ),

                                           ],
                                         ),
                                       children: [
                                         SizedBox(
                                           width: 388.w,
                                           child: Divider(color: Colors.grey[200],),
                                         ),
                                         Padding(
                                           padding: const EdgeInsets.symmetric(vertical: 10),
                                           child: Card(
                                             child: Container(
                                               //height: 200.h,
                                               width: 388.w,
                                               decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(8.r)
                                               ),
                                               child: Padding(
                                                 padding: const EdgeInsets.all(10.0),
                                                 child: Column(
                                                   mainAxisAlignment: MainAxisAlignment.center,
                                                   children: [
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(employee,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].emid} - ${state.leaveListData.data![index].employeeName}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(leaveStatus,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   //Text('${state.leaveListData.data![index].emid} - ${state.leaveListData.data![index].employeeName}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                   Container(
                                                                     decoration: BoxDecoration(
                                                                         borderRadius: BorderRadius.circular(100.r),
                                                                         color: leaveGreenLight
                                                                     ),
                                                                     child: Padding(
                                                                       padding: const EdgeInsets.all(5.0),
                                                                       child: Center(
                                                                         child: Text(state.leaveListData.data![index].status!,style: TextStyle(fontSize: 6.sp, color: leaveGreen),),
                                                                       ),
                                                                     ),
                                                                   )
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(height: 5.h,),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(docNo,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].emid}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(applicationDate,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   Text('${state.leaveListData.data![index].dateOfApply}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(height: 5.h,),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(lastActionBy,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].employeeName}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(lastActionOn,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   Text('${state.leaveListData.data![index].dateOfApply}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(height: 5.h,),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(leaveType,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].leaveType}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(availableBalance,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   Text('${state.leaveListData.data![index].noOfLeave}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(height: 5.h,),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(fromDate,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].fromDate}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(leaveValue,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   Text('${state.leaveListData.data![index].noOfLeave}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(height: 5.h,),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Text(tillDate,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                               Text('${state.leaveListData.data![index].toDate}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                             ],
                                                           ),
                                                         ),

                                                         SizedBox(
                                                           width: 150.w,
                                                           child: Row(
                                                             children: [
                                                               Column(
                                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                                 children: [
                                                                   Text(totalLeave,style: TextStyle(color: Colors.grey,fontSize: 10.sp),),
                                                                   Text('${state.leaveListData.data![index].noOfLeave}',style: TextStyle(color: Colors.black,fontSize: 7.sp),),
                                                                 ],
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                   ],
                                                 ),
                                               ),
                                             ),
                                           ),
                                         )
                                       ],
                                     ),
                                   );
                                 },
                               ),
                             ),
                           )*/
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }
            return Utils.appLoaderWithBg(context);
        },
      ),
    );

  }
}
