// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:myprettynotesapp/myText.dart';

// class AddNote extends StatefulWidget {
//   const AddNote({super.key});

//   @override
//   State<AddNote> createState() => _AddNoteState();
// }

// class _AddNoteState extends State<AddNote> {




//   String Images = "images/Red.png";
//   TextEditingController titel = TextEditingController();
//   TextEditingController note = TextEditingController();
//   Future<void> addNote() async {
// String? currentUserEmail = FirebaseAuth.instance.currentUser?.email;

// await FirebaseFirestore.instance.collection("notes").add({
//     "title": titel.text,
//     "note": note.text,
//     "date": DateTime.now(),
//     "image": Images,
//     "email": currentUserEmail,
// });
// }
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: MyText(text: "New Note", size: 24.sp, thisfontWeight: FontWeight.bold, textColor: Colors.black),
//         backgroundColor: Color(0xffE8D5FF),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black,size: 25.sp,),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         actions: [
//           InkWell(
//             onTap: (){
//               if (titel.text.isEmpty || note.text.isEmpty) {
//                          ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Row(
//                             children: [
//                               Icon(Icons.warning, color: Colors.white),
//                               SizedBox(width: 10),
//                               Text("Please fill in both the title and note fields."),
//                             ],
//                           ),
//                           backgroundColor: Colors.redAccent,
//                           behavior: SnackBarBehavior.floating,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       );
      
//                 return;
//               }

//               addNote();
//                ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Row(
//                             children: [
//                               Icon(Icons.done, color: Colors.white),
//                               SizedBox(width: 10),
//                               Text("Note added successfully"),
//                             ],
//                           ),
//                           backgroundColor: Colors.green,
//                           behavior: SnackBarBehavior.floating,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       );

//             },
//             child: Container(
//               margin: EdgeInsets.only(right: 16.w),
//                     height: 40.h,
//                     width: 40.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xffAD46FF),
//                     Color(0xff615FFF),
//                   ],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//               ),
//                child: Icon(Icons.check, color: Colors.white,size: 24.sp,),
//               ),
//           )
//         ],

//       ),
//       backgroundColor: Color(0xffE8D5FF),
//         body: Padding(
//           padding:  EdgeInsets.all(16.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 20.h,),
//               Container(
//                 height: 406.h,
//                 padding: EdgeInsets.all(12),
          
//                 decoration: BoxDecoration(
//                   color: Color(0xFFF4ECFF),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Column(
//                   children: [
                   
//                     TextField(
//                       controller:titel ,
//               decoration: InputDecoration(
//                 hintText: "Title",
//                 hintStyle: TextStyle(
//                 fontSize: 20.sp,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xff99A1AF),
//                  fontFamily: "Poppins"
//               ),
          
//                 border: InputBorder.none, 
//               ),
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.bold,
//                 color:Colors.black,
//                  fontFamily: "Poppins"
//               ),
//                     ),
              
                  
//                     TextField(
//                        controller:note,
//               maxLines: null, 
//               decoration: InputDecoration(
//                 hintText: "Write your note...",
//                 hintStyle: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w500,
//                 color: Color(0xff99A1AF),
//                 fontFamily: "Poppins"
//               ),
//                 border: InputBorder.none,
                
//               ),
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w500,
//                 color:Colors.black,
//                  fontFamily: "Poppins"
//               ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 24.h,),
//               MyText(text: "Note Color", size: 16.sp, thisfontWeight: 
//               FontWeight.w500, textColor: Color(0xff4A5565),textAlign: TextAlign.start,)
//            , SizedBox(height: 12.h,),
//            Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   Images = "images/Red.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xffFFAFA3),
//               ),
//                          ),
//             ),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Orange.png";
//                 });
//               },
//               child: InkWell(
//                 child: Container(
//                 height: 50.h,
//                 width: 50.w,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Color(0xffFFC470),
//                 ),
//                            ),
//               ),
//             ),
//             InkWell(
//                onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Yellow.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xffFBD767),
//               ),
//                          ),
//             ),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Soft yellow.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xffFDF5A3),
//               ),
//                          ),
//             ),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Green.png";
//                 });
//               },

//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xff85E0A3),
//               ),
//                          ),
//             ),
           

//            ],)
            
//            , SizedBox(height: 12.h,),
//            Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//             InkWell(
//                onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Grey.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color.fromARGB(255, 153, 151, 151),
//               ),
//                          ),
//             ),
//             InkWell(
//                 onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Pink.png";
//                 });
//               },

//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xffFFBDF2),
//               ),
//                          ),
//             ),
//             InkWell(
//                onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Mauve.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xffD9B8FF),
//               ),
//                          ),
//             ),
//             //images\Colour=Aqua blue.png
//             InkWell(
//                   onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Sky blue.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xff80CAFF),
//               ),
//                          ),
//             ),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   Images = "images/Colour=Aqua blue.png";
//                 });
//               },
//               child: Container(
//               height: 50.h,
//               width: 50.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Color(0xff75D7F0),
//               ),
//                          ),
//             ),
           

//            ],)
            
//             ],
//           ),
//         ),

//     );
//   }
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:myprettynotesapp/myText.dart';

class AddNote extends StatefulWidget {
  const AddNote({super.key});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  String Images = "images/Red.png";
  TextEditingController titel = TextEditingController();
  TextEditingController note = TextEditingController();

  Future<void> addNote() async {
    String? currentUserEmail = FirebaseAuth.instance.currentUser?.email;

    await FirebaseFirestore.instance.collection("notes").add({
      "title": titel.text,
      "note": note.text,
      "date": DateTime.now(),
      "image": Images,
      "email": currentUserEmail,
    });
  }

  Color _getDarkerBorderColor(Color color) {
    return HSLColor.fromColor(color)
        .withLightness((HSLColor.fromColor(color).lightness - 0.15).clamp(0.0, 1.0))
        .toColor();
  }

  Widget buildColorOption(String imagePath, Color colorValue) {
    bool isSelected = Images == imagePath;
    return InkWell(
      onTap: () {
        setState(() {
          Images = imagePath;
        });
      },
      child: Container(
        height: 50.h,
        width: 50.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorValue,
          border: isSelected
              ? Border.all(color: _getDarkerBorderColor(colorValue), width: 3.w)
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MyText(text: "New Note", size: 24.sp, thisfontWeight: FontWeight.bold, textColor: Colors.black),
        backgroundColor: const Color(0xffE8D5FF),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 25.sp),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          InkWell(
            onTap: () {
              if (titel.text.isEmpty || note.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.warning, color: Colors.white),
                        SizedBox(width: 10),
                        Text("Please fill in both the title and note fields."),
                      ],
                    ),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
                return;
              }
              addNote();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.done, color: Colors.white),
                      SizedBox(width: 10),
                      Text("Note added successfully"),
                    ],
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
              Navigator.pop(context);
            },
            child: Container(
              margin: EdgeInsets.only(right: 16.w),
              height: 40.h,
              width: 40.w,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xffAD46FF), Color(0xff615FFF)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Icon(Icons.check, color: Colors.white, size: 24.sp),
            ),
          )
        ],
      ),
      backgroundColor: const Color(0xffE8D5FF),
      body: Padding(
        padding: EdgeInsets.all(16.h),
        child: SingleChildScrollView( 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Container(
                height: 406.h,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4ECFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: titel,
                      decoration: InputDecoration(
                        hintText: "Title",
                        hintStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: const Color(0xff99A1AF), fontFamily: "Poppins"),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black, fontFamily: "Poppins"),
                    ),
                    TextField(
                      controller: note,
                      maxLines: null,
                      decoration: InputDecoration(
                        hintText: "Write your note...",
                        hintStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500, color: const Color(0xff99A1AF), fontFamily: "Poppins"),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500, color: Colors.black, fontFamily: "Poppins"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              MyText(text: "Note Color", size: 16.sp, thisfontWeight: FontWeight.w500, textColor: const Color(0xff4A5565), textAlign: TextAlign.start),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildColorOption("images/Red.png", const Color(0xffFFAFA3)),
                  buildColorOption("images/Colour=Orange.png", const Color(0xffFFC470)),
                  buildColorOption("images/Colour=Yellow.png", const Color(0xffFBD767)),
                  buildColorOption("images/Colour=Soft yellow.png", const Color(0xffFDF5A3)),
                  buildColorOption("images/Colour=Green.png", const Color(0xff85E0A3)),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildColorOption("images/Colour=Grey.png", const Color.fromARGB(255, 153, 151, 151)),
                  buildColorOption("images/Colour=Pink.png", const Color(0xffFFBDF2)),
                  buildColorOption("images/Colour=Mauve.png", const Color(0xffD9B8FF)),
                  buildColorOption("images/Colour=Sky blue.png", const Color(0xff80CAFF)),
                  buildColorOption("images/Colour=Aqua blue.png", const Color(0xff75D7F0)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}