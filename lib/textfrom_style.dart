import 'package:flutter/material.dart';

class TextFieldInput extends StatelessWidget{
  final TextEditingController textEditingControllert;
  final bool isPass;
  final String hinText;
  final IconData icon;

   const TextFieldInput({super.key,
     required this.textEditingControllert,
     this.isPass = false,
     required this.hinText,
     required this.icon,
   }
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      child: TextField(
        obscureText: isPass,
        controller: textEditingControllert,
        decoration: InputDecoration(
          hintText: hinText,
          hintStyle: TextStyle(
            color: Colors.black45,
            fontSize: 18
          ),
          prefixIcon: Icon(icon,color: Colors.black45,),
          contentPadding: EdgeInsets.symmetric(vertical: 15,horizontal: 20),
          border: InputBorder.none,
          filled: true,
          fillColor: Color(0xFFedf0f8,),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none
          ),
            focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(width: 2,color: Colors.lightBlueAccent)
      ),
        ),
      ),
    );
  }
  
}