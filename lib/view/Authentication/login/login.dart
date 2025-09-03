import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/bloc/authBloc/authBloc.dart';
import 'package:swc/main.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/custom_button.dart';
import 'package:swc/utils/custome_textformfield.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/Authentication/login/widgets/back_ground_card.dart';
import 'package:swc/view/Authentication/login/widgets/logo_section.dart';


class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {

  bool rememberMe=false;
  bool obscure=true;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state){

        },
      builder: (context,state){
          return Scaffold(
            body: Center(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  const BackGroundCard(),

                  SizedBox(
                    height: 400.h,
                    width: 400.w,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // email
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          child: CustomTextFormField(
                            controller: email,
                            hintText: 'Email',
                            hintStyle: TextStyle(color: Colors.grey,fontSize: 15.sp),
                            prefixIcon: Icons.mail_outline,
                          ),
                        ),

                        //password
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 5),
                          child: CustomTextFormField(
                            controller: password,
                            hintText: 'Password',
                            hintStyle: TextStyle(color: Colors.grey,fontSize: 15.sp),
                            prefixIcon: Icons.lock_outline,
                            suffixIcon: IconButton(
                                onPressed: (){
                                  setState(() {
                                    obscure?obscure=false:obscure=true;
                                  });
                                },
                                icon: Icon(obscure?Icons.visibility_outlined:Icons.visibility_off_outlined)),
                            obscureText: obscure,
                          ),
                        ),


                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Checkbox(
                                      value: rememberMe,
                                      side: const BorderSide(color: Colors.black,width: 2),
                                      activeColor: primaryColor2,
                                      onChanged: (v){
                                        setState(() {
                                          rememberMe?rememberMe=false:rememberMe=true;
                                        });
                                      }),
                                  Text('Remember me',style: TextStyle(fontSize: 15.sp,fontWeight: FontWeight.w400),)
                                ],
                              ),
                              InkWell(
                                  onTap: (){

                                  },
                                  child: Text('Forgot Password?',style: TextStyle(fontSize: 15.sp,fontWeight: FontWeight.w400),))
                            ],
                          ),
                        ),

                        // login button
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: CustomButton(
                              buttonText: 'Log In',
                              buttonTextStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 18.sp,color: Colors.white),
                              buttonColor: primaryColor1,
                              buttonHeight: 60.h,
                              buttonWidth: 343.w,
                              borderRadious: 12,
                              onTap: ()async{
                                if(email.text.isEmpty || password.text.isEmpty){
                                  Utils.showGenericToast('Must be fill both the fields!', Colors.red);
                                }else{
                                  context.read<AuthBloc>().add(UserLoginEvent(email: email.text, password: password.text));
                                }
                              }
                          ),
                        ),

                        // register text button
                        /*Padding(
                   padding: const EdgeInsets.all(5.0),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text("Don't have an account? ",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15.sp),),
                       InkWell(
                         onTap: (){

                         },
                           child: Text('Register',style: TextStyle(color: primaryColor2,fontSize: 15.sp,fontWeight: FontWeight.w400),)),
                     ],
                   ),
                 ),*/
                      ],
                    ),
                  ),
                  Positioned(
                      top: -70.h,
                      child: const LogoSection())
                ],
              ),
            ),
          );
      },
    );

  }
}
