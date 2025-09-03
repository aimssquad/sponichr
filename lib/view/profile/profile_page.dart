import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:swc/bloc/profileBloc/profileBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/data_model/auth_model/employee_login_data.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/image_video_pick.dart';
import 'package:swc/utils/images.dart';

import '../../utils/utils.dart';


class ProfilePage extends StatelessWidget {

  const ProfilePage({
    super.key,
  });

  Widget singleListTile(String icon, String title, String subTitle, bool divider){
    return Column(
      //mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ListTile(
          visualDensity: const VisualDensity(vertical: -3),
          minLeadingWidth: 7.5.w,
          leading: Image(image: AssetImage(icon),height: 20.5.h, width: 15.5.w,color: Colors.black,),
          dense: true,
          title: Text(title, style: TextStyle(color: Colors.grey,fontSize: 15.sp,fontWeight: FontWeight.w500)),
          //titleTextStyle: TextStyle(color: Colors.grey,fontSize: 10.sp,fontWeight: FontWeight.w500),
          tileColor: Colors.transparent,
          subtitle: Text(subTitle,style: TextStyle(color: Colors.black,fontSize: 14.sp)),
          //subtitleTextStyle: TextStyle(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 10.sp),
        ),
        divider?const Divider(thickness: .5,color: Colors.grey,):const SizedBox()
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context,state){
        if(state is ProfileSuccessState){
          Utils.showGenericToast(state.msg.toString(), Colors.green);
        }
        if(state is ProfileErrorState){
          Utils.showGenericToast(state.msg.toString(), Colors.red);
        }

      },
      builder: (context, state){
        if(state is InItProfileState){
          return Scaffold(
              appBar: AppBar(
                backgroundColor: homeScreenBgColor,
                title: Text(profile,style: TextStyle(fontSize: 18.sp),),
                leading: BackButton(
                  color: Colors.black,
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
              ),

              body: Stack(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            //photo & name section
                            SizedBox(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Stack(
                                    alignment: Alignment.bottomRight,
                                    children: [
                                      ClipOval(
                                        child: Image.network(
                                          '$imageBaseUrl${state.userLoginData.data!.empImage!}',
                                          width: 125.h,
                                          height: 125.h,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                                height:125.h,
                                                width: 125.h,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.white,
                                                    border: Border.all(color: Colors.grey,width: .5)
                                                ),
                                                child: Icon(Icons.person, size: 100.h)); // Fallback icon
                                          },
                                        ),
                                      ),
                                      Positioned(
                                        right: 10.h,
                                        child: InkWell(
                                          onTap: (){
                                            context.read<ProfileBloc>().add(ChangeShowBottomSheetValueEvent(value: true));
                                          },
                                          child: Container(
                                              height: 25.h,
                                              width: 25.h,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: primaryLightGreen
                                              ),
                                              child: Center(child: Image(image: AssetImage(ImageAsset.imageEditIcon),height: 10.h,width: 10.h,))),
                                        ),
                                      )
                                    ],
                                  ),

                                  SizedBox(height: 10.h,),
                                  Text('${state.userLoginData.data!.empFname!} ${state.userLoginData.data!.empMname!} ${state.userLoginData.data!.empLname}',style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w600,),),
                                  Text(state.userLoginData.data!.empDesignation!,style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400,fontSize: 14.sp),),
                                  Text('Employee Code - ${state.userLoginData.data!.empCode}',style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400,fontSize: 14.sp),),

                                ],
                              ),
                            ),

                            SizedBox(height: 20.h,),

                            //basic details
                            Card(
                              elevation: 5,
                              child: Container(
                                width: 388.w,
                                //height: 392.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: Colors.white
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    singleListTile(ImageAsset.mobileIcon, 'Mobile Number', state.userLoginData.data!.empPsPhone!, true),
                                    singleListTile(ImageAsset.calenderIcon, 'Date of Birth', state.userLoginData.data!.empDob!, true),
                                    singleListTile(ImageAsset.emailIcon, 'Email', state.userLoginData.data!.email!, true),
                                    singleListTile(ImageAsset.mapIcon, 'Local Address', state.userLoginData.data!.emAddress!, true),
                                    singleListTile(ImageAsset.mapIcon, 'Permanent Address', state.userLoginData.data!.emAddress!, true),
                                    singleListTile(ImageAsset.genderIcon, 'Gender', state.userLoginData.data!.empGender!, true),
                                    singleListTile(ImageAsset.maritalIcon, 'Marital Status', state.userLoginData.data!.maritalStatus!, false),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 10.h,),

                            //office details
                            Card(
                              elevation: 5,
                              child: Container(
                                width: 388.w,
                                //height: 392.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: Colors.white
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    singleListTile(ImageAsset.mobileIcon, 'Department', state.userLoginData.data!.empDepartment!, true),
                                    singleListTile(ImageAsset.calenderIcon, 'Designation', state.userLoginData.data!.empDesignation!, true),
                                    singleListTile(ImageAsset.emailIcon, 'Date of Joining', state.userLoginData.data!.empDoj!, false),

                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  state.loader !=null?state.loader!?Utils.appLoader(context):SizedBox():SizedBox()
                   ],
              ),
              bottomSheet: BlocConsumer<ProfileBloc, ProfileState>(
                  listener: (context, state){
                    if(state is InItProfileState){
                      if(state.showBottomSheetvalue){
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return Container(
                              height: 255.h,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                                child: state.imageData==null?Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(uploadImage,style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18.sp),),
                                        IconButton(
                                            onPressed: (){
                                              Navigator.pop(context);
                                              //context.read<ProfileBloc>().add(ChangeShowBottomSheetValueEvent(value: false));
                                            },
                                            icon: const Icon(Icons.clear)
                                        )
                                      ],
                                    ),
                                    Divider(thickness: .5,color: Colors.grey[350],),
                                    Row(
                                      children: [
                                        Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(5.0),
                                              child: InkWell(
                                                onTap: ()async{
                                                  await ImageVideoPick.pickImageFromCamera().then((image){
                                                    Navigator.pop(context);
                                                    context.read<ProfileBloc>().add(ShowCaptureImageInBottomSheetEvent(imageData: image));
                                                  });
                                                },
                                                child: Container(
                                                  height: 60.h,
                                                  width: 60.h,
                                                  decoration: const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: primaryGreen
                                                  ),
                                                  child: Center(child: Image(image: AssetImage(ImageAsset.cameraIcon),height: 21.h,width: 24.w,)),
                                                ),
                                              ),
                                            ),
                                            Text(camera,style: TextStyle(color: primaryGreen,fontSize: 12.sp),)
                                          ],
                                        ),
                                        SizedBox(width: 15.w,),

                                        Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(5.0),
                                              child: InkWell(
                                                onTap: ()async{
                                                  await ImageVideoPick.pickImageFromGallery().then((image){
                                                    Navigator.pop(context);
                                                    context.read<ProfileBloc>().add(ShowCaptureImageInBottomSheetEvent(imageData: image));
                                                  });
                                                },
                                                child: Container(
                                                  height: 60.h,
                                                  width: 60.h,
                                                  decoration: const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white
                                                  ),
                                                  child: Center(child: Image(image: AssetImage(ImageAsset.imageIcon),height: 24.h,width: 24.w,)),
                                                ),
                                              ),
                                            ),
                                            Text(images,style: TextStyle(color: primaryGreen,fontSize: 12.sp),)
                                          ],
                                        )
                                      ],
                                    )
                                  ],
                                ):
                                    Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            IconButton(
                                                onPressed: (){
                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(Icons.clear)
                                            )
                                          ],
                                        ),

                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(width: 4.h,color: primaryLightGreen)
                                          ),
                                          child: ClipOval(
                                            child: Image.file(
                                              File(state.imageData!.path),
                                              width: 118.h,
                                              height: 118.h,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                    height:118.h,
                                                    width: 118.h,
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.white,
                                                        border: Border.all(color: Colors.grey,width: .5)
                                                    ),
                                                    child: Icon(Icons.person, size: 100.h)); // Fallback icon
                                              },
                                            ),
                                          ),
                                        ),
                                        
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              InkWell(
                                                onTap:(){
                                                  Navigator.pop(context);
                                                  context.read<ProfileBloc>().add(ChangeUserProfileImageEvent(file: state.imageData!, key: 'emp_image'));
                                                },
                                                child: Container(
                                                  height: 34.h,
                                                  width: 105.w,
                                                  decoration: BoxDecoration(
                                                    color: primaryGreen,
                                                    borderRadius: BorderRadius.circular(50.r)
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Image(image: AssetImage(ImageAsset.editIcon),height: 15.h,width: 15.h,),
                                                      SizedBox(width: 3.w,),
                                                      Text(change,style: TextStyle(color: Colors.white,fontSize: 12.sp),)
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              SizedBox(width: 15.w,),

                                              InkWell(
                                                onTap:(){
                                                  Navigator.pop(context);
                                                  context.read<ProfileBloc>().add(BottomSheetChangeImageEvent());
                                                },
                                                child: Container(
                                                  height: 34.h,
                                                  width: 105.w,
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(50.r),
                                                    border: Border.all(color: primaryGreen,width: .5)
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Image(image: AssetImage(ImageAsset.deleteIcon),height: 15.h,width: 15.h,),
                                                      SizedBox(width: 3.w,),
                                                      Text(delete,style: TextStyle(color: primaryGreen,fontSize: 12.sp),)
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    )
                              ),
                            );
                          },
                        );
                      }
                    }
                  },
                builder: (context, state) {
                  return const SizedBox.shrink();
                },
              )
          );
        }
        return Utils.appLoaderWithBg(context);

      },
    );

  }
}
