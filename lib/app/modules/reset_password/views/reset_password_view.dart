import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/reset_password/view_model/reset_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class ResetPasswordView extends GetView<ResetPasswordController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     backgroundColor: Colors.white,
     appBar: AppBar(
       backgroundColor: Colors.white,

       leading: CommonBackButton.backButton(onTap: (){
       Get.back();
              }
              )
     ),
     body: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 54),
       child: Column(

         mainAxisAlignment: MainAxisAlignment.start,
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [


          controller.isSubmitted.value == false ?
           Expanded(
             child: ListView(
               children: [
                 Text('Create Your New ',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 30),),
                 Text('Password',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 30)),
                 SizedBox(height: 8,),
                 Text(' Your new password  must be different',style: TextStyle(fontSize: 12,color: Color(0xFFB6BABD))),
                 Text(' from previous password',style: TextStyle(fontSize: 12,color: Color(0xFFB6BABD))),
                 SizedBox(height: 32,),
                 Obx(()=>
                     CommonInputField.inputField(
                       isObSecure: controller.isNewPasswordObscure.value,
                         controller: controller.newPassword, hint: 'password',
                         suffixIcon: GestureDetector(
                            onTap: (){
                              controller.isNewPasswordObscure.value = !controller.isNewPasswordObscure.value;
                            },
                             child: Icon(controller.isNewPasswordObscure.value  == false ? Icons.visibility_off : Icons.visibility)),
                         focusNode: controller.newPasswordFocus,
                         focusBorder: controller.isNewPasswordFocusedBorder.value


                     ),
                 ),

                 SizedBox(height: 16,),
                Obx(()=>
                    CommonInputField.inputField(
                      isObSecure: controller.isConfirmPasswordObscure.value,
                      controller: controller.confirmPassword, hint: 'confirm password',
                        suffixIcon: GestureDetector(
                            onTap: (){
                              controller.isConfirmPasswordObscure.value = !controller.isConfirmPasswordObscure.value;
                            },
                            child: Icon(controller.isConfirmPasswordObscure.value == false ? Icons.visibility_off : Icons.visibility,)),
                            focusNode: controller.confirmPasswordFocus,
                            focusBorder: controller.isConfirmPasswordFocusedBorder.value,


                    ),
                ),
                 SizedBox(height: 24,),
                 Row(
                   children: [
                     Icon(Icons.check_circle,size: 14,color: Color(0xFF5070EE),),
                     SizedBox(width: 4,),
                     Text('Must not contain your name or email',style: TextStyle(fontSize: 12,color: Color(0xFF5070EE)),)
                   ],
                 ),
                 SizedBox(height: 4,),
                 Row(
                   children: [
                     Icon(Icons.check_circle,size: 14,color: Color(0xFFB6BABD),),
                     SizedBox(width: 4,),
                     Text('At least 8 characters',style: TextStyle(fontSize: 12,color: Color(0xFFB6BABD)),)
                   ],
                 ),
                 SizedBox(height: 4,),
                 Row(
                   children: [
                     Icon(Icons.check_circle,size: 14,color: Color(0xFFB6BABD),),
                     SizedBox(width: 4,),
                     Text('Contains a symbols or number',style: TextStyle(fontSize: 12,color: Color(0xFFB6BABD)),)
                   ],
                 ),
               ],
             ),
           )
           : Expanded(
             child: Container(
              alignment: Alignment.center,
              child:Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/images/reset_pass.png'),
                  Text('Password Updated!',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,),),
                  Text(' Your password has been setup',style: TextStyle(color: Color(0xFFB6BABD)),),
                  Text('successfully',style: TextStyle(color: Color(0xFFB6BABD)),),
                ],
              ),
                       ),
           ),
           Obx(()=>
               Container(
                   margin: EdgeInsets.only(bottom: 16),
                   child: CommonElevatedButton.btn(onPressed: (){}, text: controller.isSubmitted.value ==false ? 'RESET PASSWORD' : 'BACK TO LOGIN',btnColor: Color(0xff264DF0) )
               ),
           )



         ],
       ),
     ),
   );
  }
  
}