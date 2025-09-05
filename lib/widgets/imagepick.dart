import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class Imagepick extends StatefulWidget {
  const Imagepick({super.key});

  @override
  State<Imagepick> createState() => _ImagepickState();
}

class _ImagepickState extends State<Imagepick> {
  File? image;

  void pickImage()async{
    ImagePicker picker = ImagePicker();
    final pickedImage=await picker.pickImage(source: ImageSource.gallery);
    if(pickedImage!=null){
      image=File(pickedImage.path);
    }
setState(() {

});

  }
  @override
  Widget build(BuildContext context) {
     return InkWell(
       onTap: () {
         pickImage();
       },
       child: Container(
        height: 200,
        decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(20),
            border: Border.all()
        ),

        padding: EdgeInsets.all(8),
        child: Center(child:image!=null? Image.file(image!,width: double.infinity,fit: BoxFit.fill,): Text('pick a image',style: TextStyle(fontSize: 20),)),
           ),
     );
  }
}
