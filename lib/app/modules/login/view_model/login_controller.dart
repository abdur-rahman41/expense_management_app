import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/login/models/user_model.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController{
  DatabaseService databaseService = DatabaseService();
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FocusNode userNameFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();

  RxBool userNameFocusedBorder = false.obs;
  RxBool passwordFocusedBorder = false.obs;
  RxBool isUserNameObscure = false.obs;
  RxBool isPasswordObscure = true.obs;
  RxBool isLoading = false.obs;
  late UserModel User;




  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final FirebaseAuth _auth = FirebaseAuth.instance;

      // getDeviceToken();

      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      isLoading.value =true;

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw Exception("Google sign-in returned null user.");
      }

      final client =  await databaseService.loadUser(user.uid);
      isLoading.value =false;



      if(client != null)
        {
          UserModel userModel = UserModel(name: user.displayName, uid: user.uid, gmail: user.email, imgUrl: user.photoURL);
          PreferenceManager.writeData(key: 'user-id', value: user!.uid);
          Get.toNamed(Routes.HOME,arguments: [userModel]);
        }
      else{
        UserModel userModel = UserModel(name: user.displayName, uid: user.uid, gmail: user.email, imgUrl: user.photoURL);
        databaseService.saveUser(userModel.toJson());
        PreferenceManager.writeData(key: 'user-id', value:user!.uid);
        Get.toNamed(Routes.HOME,arguments: [userModel]);

      }



    } catch (e) {
      print('Google Sign-In Error: $e');
      Get.snackbar("Google Sign-In Failed", e.toString());
    }
  }

  fetchUser() async {
   var userID =  PreferenceManager.readData(key: 'user-id');
    var us =  await databaseService.loadUser(userID??'');
    User = UserModel(name: us!['name'], uid:us['uid'], gmail: us['gmail'], imgUrl: us['imgUrl']);

    print("user : $us");
  }

  // Future<void> getDeviceToken() async {
  //   FirebaseMessaging messaging = FirebaseMessaging.instance;
  //
  //   try {
  //     String? token = await messaging.getToken();
  //     print("✅ Device Token: $token");
  //     PreferenceManager.writeData(key: 'device-token', value: token);
  //   } catch (e) {
  //     print("❌ Error getting device token: $e");
  //   }
  // }

  Future<void> getDeviceToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission (iOS)
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      try {
        String? token = await messaging.getToken();
        print("✅ Device Token: $token");
        PreferenceManager.writeData(key: 'device-token', value: token);
      } catch (e) {
        print("❌ Error getting device token: $e");
      }
    } else {
      print("❌ Notification permission not granted");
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
    fetchUser();


  }
}