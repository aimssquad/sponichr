import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/custom_button.dart';
import 'package:swc/utils/file_pick.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';


class LeaveApply extends StatefulWidget {
  final String totalLeaveBalance;
  const LeaveApply({
    required this.totalLeaveBalance,
    super.key});

  @override
  State<LeaveApply> createState() => _LeaveApplyState();
}

class _LeaveApplyState extends State<LeaveApply> {

  TextEditingController remarksText =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LeaveBloc()..add(InitialLeaveApplyEvent()),
      child: BlocConsumer<LeaveBloc, LeaveState>(
        listener: (context,state){
          if(state is LeaveErrorState){
            return Utils.showGenericToast(state.msg, Colors.red);
          }

          if(state is LeaveSuccessState){
            return Utils.showGenericToast(state.msg, Colors.green);
          }

          if(state is NavigateBackState){
            Navigator.pop(context);
          }
        },
        builder: (context, state){
          if(state is InitialLeaveApplyState){
            return Scaffold(
              appBar: AppBar(
                backgroundColor: homeScreenBgColor,
                leading: BackButton(
                  color: Colors.black,
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
                title: Text(leaveApply,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w600),),
              ),
              body: Stack(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          // total leave balance
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(totalLeaveBalance,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(width: 200.w,child: Divider(color: Colors.grey.withOpacity(.5),)),
                              Container(
                                decoration: BoxDecoration(shape: BoxShape.circle,color: Colors.grey.withOpacity(.3)),
                                child:  Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Text(widget.totalLeaveBalance,style: TextStyle(fontSize: 14.sp,color: primaryPurple),),
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 15.h,),


                          // select leave type
                          Container(
                            height: 45.h,
                            width: 400.w,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(color: Colors.grey,width: .5.h)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(context.read<LeaveBloc>().selectedLeaveType,style: TextStyle(color: Colors.black, fontSize: 14.sp),),
                                  //Icon(Icons.keyboard_arrow_down_outlined,color: Colors.black,),
                                  DropdownButton(
                                    icon: const Icon(Icons.keyboard_arrow_down_outlined,color: Colors.black,),
                                      underline: const SizedBox(),
                                      items: state.leaveTypeData.data!.map((item){
                                        return DropdownMenuItem(
                                          value: item,
                                          child: Text(item.leaveTypeName!),
                                        );
                                      }).toList(),
                                      onChanged: (v){
                                      print(v!.leaveTypeName.toString());
                                      context.read<LeaveBloc>().add(ChangeLeaveTypeValueEvent(leaveType: v.leaveTypeName!.toString(), leaveTypeId: v.id!));
                                      }
                                  )
                                ],
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(leaveBalance,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                  Text(context.read<LeaveBloc>().leaveBalanceForSelectedLeaveType==null?'-':context.read<LeaveBloc>().leaveBalanceForSelectedLeaveType.toString()),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 15.h,),

                          //from date and select date type
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(fromDate,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Container(
                                height: 45.h,
                                width: 400.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6.r),
                                    border: Border.all(color: Colors.grey, width: .5)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(context.read<LeaveBloc>().leaveApplyFromDate,style: TextStyle(color: Colors.black,fontSize: 14.sp),),
                                      InkWell(
                                          onTap: ()async{
                                            Utils.pickDate(context).then((date){
                                              print('picked date:: ${date}');
                                              date!=null?context.read<LeaveBloc>().add(ChangeLeaveApplyFromDateEvent(fromDate: DateFormat("dd MMM, yyyy").format(date),rawDate: date)):null;
                                            });

                                          },
                                          child: Image(image: AssetImage(ImageAsset.calenderIcon2),height: 20.h,width: 20.w,color: Colors.black,)),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 15.h,),


                          // to date and select date type
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(toDate,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Container(
                                height: 45.h,
                                width: 400.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6.r),
                                    border: Border.all(color: Colors.grey, width: .5)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(context.read<LeaveBloc>().leaveApplyToDate,style: TextStyle(color: Colors.black,fontSize: 14.sp),),
                                      InkWell(
                                          onTap: ()async{
                                            Utils.pickDate(context).then((date){
                                              print('picked date:: ${date}');
                                              date!=null?context.read<LeaveBloc>().add(ChangeLeaveApplyToDateEvent(toDate: DateFormat("dd MMM, yyyy").format(date),rawDate: date)):null;
                                            });

                                          },
                                          child: Image(image: AssetImage(ImageAsset.calenderIcon2),height: 20.h,width: 20.w,color: Colors.black,)),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(totalDays,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                                  Text(context.read<LeaveBloc>().noOfDaysFromSelectedDates==null?'-':'${context.read<LeaveBloc>().noOfDaysFromSelectedDates.toString()} Day(s)'),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 15.h,),

                          // remarks
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(remarks,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Container(
                                height: 80.h,
                                width: 400.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(color: Colors.grey,width: .5.h)
                                ),
                                child: TextFormField(
                                  controller: remarksText,
                                  maxLines: null,  // Allows multiple lines
                                  keyboardType: TextInputType.multiline,  // Enables multi-line input
                                  decoration:  InputDecoration(
                                      border: InputBorder.none,  // Removes borders
                                      contentPadding: const EdgeInsets.all(10),
                                      hintText: addRemarksNote,
                                      hintStyle: TextStyle(color: Colors.black,fontSize: 14.sp,fontWeight: FontWeight.w400)
                                  ),
                                  onChanged: (remarks){
                                    context.read<LeaveBloc>().add(AddRemarksEvent(remarks: remarksText.text));
                                  },
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 15.h,),


                          // email notification to
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(emailNotificationTo,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Container(
                                height: 45.h,
                                width: 400.w,
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey, width: 0.5.h),
                                    borderRadius: BorderRadius.circular(8.h)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Image(image: AssetImage(ImageAsset.profileIcon),color: Colors.black,height: 20.h,),
                                            SizedBox(width: 10.w,),
                                            Text(context.read<LeaveBloc>().selectedMailToEmployee, style: TextStyle(color:  Colors.black, fontSize: 14.sp),)
                                          ],
                                        ),
                                        InkWell(
                                          onTap: (){
                                            context.read<LeaveBloc>().add(GetEmployeeEmailListEvent());
                                          },
                                            child: Image(image: AssetImage(ImageAsset.searchIcon),color: Colors.black,height: 20.h)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              context.read<LeaveBloc>().showEmployeeEmailList? Container(
                                height: 100.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),color: Colors.white
                                ),
                                child: context.read<LeaveBloc>().employeeEmailListData!.data!.isEmpty?const Center(
                                  child: const Text(noDataMsg),
                                ):Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ListView.builder(
                                    itemCount: context.read<LeaveBloc>().employeeEmailListData!.data!.length,
                                    itemBuilder: (context, index){
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 5),
                                        child: InkWell(
                                          onTap: (){
                                            context.read<LeaveBloc>().add(SetEmailToEmployeeEvent(email: context.read<LeaveBloc>().employeeEmailListData!.data![index].email!, name: context.read<LeaveBloc>().employeeEmailListData!.data![index].name!));
                                          },
                                            child: Text(context.read<LeaveBloc>().employeeEmailListData!.data![index].name!)),
                                      );
                                    },
                                  ),
                                )
                              ): const SizedBox()
                            ],
                          ),

                          SizedBox(height: 15.h,),

                          // file upload
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(uploadYourFile,style: TextStyle(color: Colors.grey,fontSize: 14.sp),),
                              SizedBox(height: 5.h,),
                              Container(
                                height: 45.h,
                                width: 400.w,
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey, width: 0.5.h),
                                    borderRadius: BorderRadius.circular(8.h)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Image(image: AssetImage(ImageAsset.fileUploadIcon),color: Colors.black,height: 20.h),
                                            SizedBox(width: 10.w,),
                                            Text(context.read<LeaveBloc>().pickedFileName.length>20?context.read<LeaveBloc>().pickedFileName.substring(0,20):context.read<LeaveBloc>().pickedFileName, style: TextStyle(color:  Colors.black, fontSize: 14.sp),)
                                          ],
                                        ),
                                        InkWell(
                                          onTap: (){
                                            FilePick.pickFile().then((file){
                                              context.read<LeaveBloc>().add(AddPickedFileEvent(file: file!));
                                            });
                                          },
                                            child: Image(image: AssetImage(ImageAsset.fileUploadIcon),color: Colors.grey,height: 20.h)),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 20.h,),


                          //submit button
                          CustomButton(
                              buttonText: submit,
                              buttonTextStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 18.sp,color: Colors.white),
                              buttonColor: primaryColor1,
                              buttonHeight: 50.h,
                              buttonWidth: 400.w,
                              borderRadious: 8,
                              onTap: ()async{
                                context.read<LeaveBloc>().add(LeaveApplyEvent());
                              }
                          ),


                        ],
                      ),
                    ),
                  ),
                  state.loader? Utils.appLoader(context): const SizedBox()
                ],
              ),
            );
          }
          return Utils.appLoaderWithBg(context);
        },
      ),
    );
  }
}
