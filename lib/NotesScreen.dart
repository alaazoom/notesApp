import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myprettynotesapp/addNote.dart';
import 'package:myprettynotesapp/editNote.dart';
import 'package:myprettynotesapp/myText.dart';

class NotesHome extends StatefulWidget {
  const NotesHome({super.key});

  @override
  State<NotesHome> createState() => _NotesHomeState();
}

class _NotesHomeState extends State<NotesHome> {
  final String? currentUserEmail = FirebaseAuth.instance.currentUser?.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        child: Column(
          children: [
            SizedBox(height: 50.h),
            MyText(
              text: "My Notes",
              size: 32.sp,
              thisfontWeight: FontWeight.w700,
              textColor: Colors.black,
            ),
            
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("notes")
                    .where("email", isEqualTo: currentUserEmail) 
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children:[
                        Image.asset("images/nodata.png",width: 180.w,height: 180.h,),
                        SizedBox(height: 24.h,),
                        MyText(text: "No notes yet", size: 24.sp, thisfontWeight: FontWeight.w600,
                         textColor: Color(0xff1E2939)),
                         SizedBox(height: 12.h,),
                         MyText(text: "Start capturing your thoughts and\nideas by creating your first note", 
                         size: 16.sp, thisfontWeight: FontWeight.w500, textColor: Color(0xff6A7282),textAlign: TextAlign.center,)
                        
                      ]),
                    );
                  }

                  return GridView.builder(
                    gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      // childAspectRatio: 0.9,
                      crossAxisSpacing: 5.h,
                      mainAxisSpacing: 5.h,
                    ),
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      var data = snapshot.data!.docs[index];
                      return InkWell(
                        onLongPress: () {
                          AwesomeDialog(
                      context: context,
                      dialogType: DialogType.question,
                      title: "Edit or Delete Note?",
                      titleTextStyle: TextStyle(fontSize: 18.sp, fontWeight: 
                      FontWeight.w600, color: Color(0xff1E2939)),
                      
                      btnOkText: "Edit Note",
                      btnOkOnPress: () { Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditNote(
                                noteId: data.id,
                                Images: data['image'],
                                title: data['title'],
                                note: data['note'],
                              ),
                            ),
                          );},
                      btnCancelText: "Delete Note",
                      btnCancelOnPress: () {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.warning,
                          title: "Are you sure you want to delete this note?",
                          titleTextStyle: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600, color: Color(0xff1E2939)),
                          btnOkText: "Yes, Delete",
                          btnOkOnPress: () async {
                            await FirebaseFirestore.instance.collection("notes").doc(data.id).delete();
                          },
                          btnCancelText: "No, Keep it",
                          btnCancelOnPress: () {},
                        ).show();
                      },
                    ).show();
                                             
                        },
                        child: Stack(
                          children: [
                            ClipRRect(
                           
                              child: Image.asset(
                                data['image'],
                                width: 180.w,
                                height: 170.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                               Positioned(
                             top: 20.h,
                                left:40.w,
                                right: 10.w,
                                bottom: 20.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyText(
                                    text: data['title'],
                                    size: 18.sp,
                                    thisfontWeight: FontWeight.bold,
                                    textColor: Colors.white, 
                                  ),
                                  SizedBox(height: 5.h),
                                  MyText(
                                    text: data['note'],
                                    size: 14.sp,
                                    thisfontWeight: FontWeight.w400,
                                    textColor: Colors.white70,
                                    
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 68.h,
        width: 68.w,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xffAD46FF), Color(0xff615FFF)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: FloatingActionButton(
          onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddNote()),
                );
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Icon(Icons.add, color: Colors.white, size: 32.sp),
        ),
      ),
    );
  }
}