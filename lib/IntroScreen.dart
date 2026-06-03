import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:myprettynotesapp/NotesScreen.dart';
import 'package:myprettynotesapp/myText.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  Future<UserCredential> signInWithGoogle(BuildContext context) async {
  // Trigger the authentication flow
  final GoogleSignIn googleSignIn = GoogleSignIn();

final GoogleSignInAccount? googleUser =
    await googleSignIn.signIn();
  // Obtain the auth details from the request
  final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

  // Create a new credential
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken,
    idToken: googleAuth?.idToken,
  );
  print("========================================");
  print("Google Sign-In successful");
  print("========================================");
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> NotesHome()));
  // Once signed in, return the UserCredential
  return await FirebaseAuth.instance.signInWithCredential(credential);
  

}

Future<void> handleAuth() async {
  final user = FirebaseAuth.instance.currentUser;

  if (user != null) {
    final GoogleSignIn googleSignIn = GoogleSignIn();

    await googleSignIn.signOut();
    await FirebaseAuth.instance.signOut();

    print("تم تسجيل الخروج");
  } else {
    print("المستخدم مش مسجل دخول");
  }
}
@override
  void initState() {
    handleAuth();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4ECFF),
      body: Stack(
        children: [
          Positioned(
            top: 16.h,
            left: -4.w,
            right: 20.w,
            child: Image.asset(
              'images/Saly-10.png',
              fit: BoxFit.fill,
              height:334.h,
              width: 375.w,
            ),
          ),
          Positioned(
            top: 279.h,
            right: 7.w,
            child: Image.asset(
              'images/Frame 159.png',
              fit: BoxFit.fill,
              height:96.h,
              width: 378.w,
            ),
          ),
          Positioned(
            top: 409.h,
            right: 42.w,
            left: 42.w,
            child: Stack(
              children: [
                Image.asset(
                  'images/Group.png',
                  fit: BoxFit.fill,
                  height:283.h,
                  width: 291.w,
                ),
                Positioned(
                  top: 45.h,
                  left: 24.w,
                  right: 24.w,
                  child: Column(
                    children: [
                      MyText(text:   'Your personal\nassistant',
                       size: 25.sp, thisfontWeight: FontWeight.bold, 
                       textColor: Color(0xff091A3C)),

                      SizedBox(height: 18.h),
                      MyText(text: 'Make small habits and\nbig goals achievable',
                        size: 14.sp,
                        thisfontWeight: FontWeight.normal,
                        textColor: Color(0xff091A3C).withOpacity(.72)),
                    ],
                  ),
                ),
              ],
            ),
          ),
     
     
          Positioned(
            top: 318.h,
            right: 8.w,
            child: Image.asset(
              'images/blood-report.png',
              fit: BoxFit.fill,
              height:130.h,
              width: 130.w,
            ),
          ),
          Positioned(
            top: 653.h,
            right: 148.w,
            child: InkWell(
              onTap: () {
                signInWithGoogle(context);
              },
              child: Stack(
                children: [
                  Image.asset(
                    'images/Polygon 1.png',
                    fit: BoxFit.fill,
                    height:90.h,
                    width: 90.w,
                  ),
                  Positioned(
                    top: 22.h,
                    left: 22.w,
                    right: 22.w,
                    bottom: 22.h,
                    child: Image.asset(
                      'images/Arrow - Right.png',
                      fit: BoxFit.fill,
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}