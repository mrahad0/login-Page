import 'package:flutter/material.dart';
import 'package:loginpage/Services/Snake_Bar.dart';
import 'package:loginpage/Services/authentication.dart';
import 'package:loginpage/home_screen.dart';
import 'package:loginpage/textfrom_style.dart';

import 'button_style.dart';
import 'login.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});


  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  bool isLoading = false;

  void signUpUser() async {
    String res = await AuthServices().signUpUser(
        email: emailController.text,
        password: passwordController.text,
        name: nameController.text
    );
    if(res == "Success"){
      setState(() {
       isLoading = true;
      });
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>HomeScreen()));
    }
    else {
      setState(() {
        isLoading = false;
      });
      MySnakeBar(res, context);
    }

  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery
        .of(context)
        .size
        .height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: double.infinity,
                height: height / 2.5,
                child: Image.asset("assets/a.png"),
              ),
              TextFieldInput(
                textEditingControllert: nameController,
                hinText: "Enter your name",
                icon: Icons.person,
              ),
              TextFieldInput(
                textEditingControllert: emailController,
                hinText: "Enter your email address",
                icon: Icons.email,
              ),
              TextFieldInput(
                textEditingControllert: passwordController,
                hinText: "Enter your Password",
                icon: Icons.lock,
              ),
              SizedBox(height: 15,),
              MyButton(onTab:signUpUser, text: "Sign Up"),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?", style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text("Log In", style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                    ),),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
