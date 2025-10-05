import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/login/models/user_model.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController{
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FocusNode userNameFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();

  RxBool userNameFocusedBorder = false.obs;
  RxBool passwordFocusedBorder = false.obs;
  RxBool isUserNameObscure = false.obs;
  RxBool isPasswordObscure = true.obs;



  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final FirebaseAuth _auth = FirebaseAuth.instance;
      DatabaseService databaseService = DatabaseService();
      // getDeviceToken();

      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw Exception("Google sign-in returned null user.");
      }
      final client =  await databaseService.loadUser(user.uid);
      PreferenceManager.writeData(key: 'user-id', value: user.uid);


      if(client != null)
        {
          UserModel userModel = UserModel(name: user.displayName, uid: user.uid, gmail: user.email, imgUrl: user.photoURL);
          PreferenceManager.writeData(key: 'user-id', value: userCredential.user!.uid);
          Get.toNamed(Routes.HOME,arguments: [userModel]);
        }
      else{
        UserModel userModel = UserModel(name: user.displayName, uid: user.uid, gmail: user.email, imgUrl: user.photoURL);
        databaseService.saveUser(userModel.toJson());
        Get.toNamed(Routes.HOME,arguments: [userModel]);

      }



    } catch (e) {
      print('Google Sign-In Error: $e');
      Get.snackbar("Google Sign-In Failed", e.toString());
    }
  }


  @override
  void onInit() {
    super.onInit();


    userNameFocus.addListener(() {

      if (userNameFocus.hasFocus) {
        userNameFocusedBorder.value = true;
      } else {
        userNameFocusedBorder.value = false;
      }

    });

    passwordFocus.addListener(() {

      if (passwordFocus.hasFocus) {
        passwordFocusedBorder.value = true;
      } else {
        passwordFocusedBorder.value = false;
      }

    });

  }
}