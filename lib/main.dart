/*import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ProfilePage(),
    );
  }
}


class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? selectedImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
      ),
      body: Center(
        child:InkWell(
          onTap: () async {
            XFile? pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
            if(pickedImage!=null){
              selectedImage = File(pickedImage.path);
            }
            setState(() {

            });
          },
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              image: selectedImage != null ? DecorationImage(image: FileImage(selectedImage!),fit: BoxFit.cover) : null,
              color: Colors.grey,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.amber
              )
            ),
          ),
        ),
      ),
    );
  }
}*/




///...image picker and image cropper
///...Uploading image-part2
/*
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ProfilePage(),
    );
  }
}



class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? selectedImg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
      ),
      body: Center(
        child:InkWell(
          onTap: () async {
            XFile? pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
            if(pickedImage!=null){
              CroppedFile? croppedImage = await ImageCropper().cropImage(sourcePath: pickedImage.path, uiSettings: [
                AndroidUiSettings(
                  lockAspectRatio: true,
                  initAspectRatio: CropAspectRatioPreset.square
                ),
                IOSUiSettings(
                  aspectRatioLockEnabled: true,
                  showCancelConfirmationDialog: true,
                  minimumAspectRatio: 1,
                  cropStyle: CropStyle.circle
                ),
                WebUiSettings(context: context)


              ]);

              if(croppedImage!=null){
                selectedImg = File(croppedImage.path);
              setState(() {

              });
              }
            }

          },
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
                image: selectedImg != null ? DecorationImage(image: FileImage(selectedImg!),fit: BoxFit.cover) : null,
                color: Colors.grey,
                shape: BoxShape.circle,
                border: Border.all(
                    color: Colors.amber
                )
            ),
          ),
        ),
      ),
    );
  }
}*/




///...Image Picker And Image Cropper
///...Uploading Image-part3



import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ProfilePage(),
    );
  }
}


class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? selectedImg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
      ),
      body: Center(
        child:InkWell(
          onTap: () async {
            XFile? pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
            if(pickedImage!=null){
              CroppedFile? croppedImage = await ImageCropper().cropImage(sourcePath: pickedImage.path, uiSettings: [
                AndroidUiSettings(
                    lockAspectRatio: true,
                    initAspectRatio: CropAspectRatioPreset.square
                ),
                IOSUiSettings(
                    aspectRatioLockEnabled: true,
                    showCancelConfirmationDialog: true,
                    minimumAspectRatio: 1,
                    cropStyle: CropStyle.circle
                ),
                WebUiSettings(context: context)


              ]);

              if(croppedImage!=null){
                selectedImg = File(croppedImage.path);
                setState(() {

                });
              }
            }

          },
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
                image: selectedImg != null ? DecorationImage(image: FileImage(selectedImg!),fit: BoxFit.cover) : null,
                color: Colors.grey,
                shape: BoxShape.circle,
                border: Border.all(
                    color: Colors.amber
                )
            ),
          ),
        ),
      ),
    );
  }
}
