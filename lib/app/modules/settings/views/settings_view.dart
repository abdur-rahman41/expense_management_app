
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expense_management_app/app/common_widgets/common_loading.dart';
import 'package:expense_management_app/app/common_widgets/settings_cart.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/settings/view_model/settings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class SettingsView extends GetView<SettingsController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
       backgroundColor: Colors.white,
       appBar: AppBar(
         backgroundColor: Colors.white,
         title: Text('Settings',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),

       ),
       body: Container(
         padding: EdgeInsets.symmetric(horizontal: 16,vertical: 24),
       
         child:Column(
           crossAxisAlignment: CrossAxisAlignment.center,

           children: [
            Obx(()=>
            controller.user.value?.imgUrl == null ? Container(child: CircularProgressIndicator(),):
                Container(

                    child:ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                          height: 60,
                          width: 60,
                          // color: Color(0xff204AEF),
                          decoration: BoxDecoration(
                            // shape: BoxShape.circle
                            borderRadius: BorderRadius.circular(30),
                            // color: Color(0xff204AEF),
                          ),

                          child: Image.network(controller.user.value?.imgUrl??'')),
                    )
                )

            // CachedNetworkImage(
            //   imageUrl: controller.user.value?.imgUrl??'',
            //   height: 60,
            //   fit: BoxFit.cover,
            //   placeholder: (context, url) => CommonLoading.loading(),
            //   errorWidget: (ctx, url, err) => Image.asset(
            //     "assets/images/no_preview.png",
            //     height: 60,
            //   ),
            // ),
            ),

             Obx(()=>Container(
               alignment: Alignment.center,
               child: Text(controller.user.value?.name??'',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),)),
            const SizedBox(height: 16,),
             SettingsCart.settingsCart(icon:Container(
               padding: EdgeInsets.all(6),
               decoration: BoxDecoration(
                 color: Colors.grey, // soft red
                 borderRadius: BorderRadius.circular(12),
               ),
               child: Icon(
                 Icons.person,
                 color: Colors.white,
                 size: 20,
               ),
             ), title: 'My Profile'),
             GestureDetector(
               onTap: (){
                 Get.toNamed(Routes.REMAINDERS);
               },
               child:   SettingsCart.settingsCart(icon :Container(
                 padding: EdgeInsets.all(6),
                 decoration: BoxDecoration(
                   color: Colors.grey, // soft red
                   borderRadius: BorderRadius.circular(12),
                 ),
                 child: Icon(
                   Icons.event,
                   color: Colors.white,
                   size: 20,
                 ),
               ),title: "Remainder"),),
             GestureDetector(
               onTap: (){
                 Get.toNamed(Routes.ADD_BILL);
               },
               child:   SettingsCart.settingsCart(icon : Container(
                 padding: EdgeInsets.all(6),
                 decoration: BoxDecoration(
                   color: Colors.grey, // soft red
                   borderRadius: BorderRadius.circular(12),
                 ),
                 child: Icon(
                   Icons.payment,
                   color: Colors.white,
                   size: 20,
                 ),
               ),title: "Bills"),),

             GestureDetector(
               onTap: (){

                 PreferenceManager.removeData(key:'user-id');
                 var userId = PreferenceManager.readData(key: 'user-id');
                 print("UserID:${userId}");
                 if(userId == null)
                   {
                     Get.offNamed(Routes.LOGIN);
                   }

               },
               child: Container(
                 color: Colors.white,
                 padding: EdgeInsets.symmetric(horizontal: 16),
                 child: Row(
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     Container(
                       padding: EdgeInsets.all(6),
                       decoration: BoxDecoration(
                         color: Color(0xffFFE5E5), // soft red
                         borderRadius: BorderRadius.circular(12),
                       ),
                       child: Icon(
                         Icons.logout,
                         color: Color(0xffFF3B3B),
                         size: 20,
                       ),
                     ),
                     const SizedBox(width: 12,),
                     Text("Logout",style: TextStyle(color:Colors.red,fontWeight: FontWeight.w500,fontSize: 14),),




                   ],
                 ),
               ),
             )
             // Expanded(child: Container()),
             //





           ],
         )
       )
   );
  }

}