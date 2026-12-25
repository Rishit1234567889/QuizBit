import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quizbit/features/auth/auth_controller.dart';
import 'package:quizbit/features/auth/screens/email_confirmation.dart';
import 'package:quizbit/widgets/customTextField.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final setPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

   final AuthController _authController=AuthController();
  bool isLoading =false;
  String? err;

  Future<void> _signUp()async{
    setState(() {
      isLoading=true;
      err=null;
    });
    bool success= await _authController.signUp(emailController.text, confirmPasswordController.text);

    setState(() {
      isLoading=false;
      err=_authController.errorMessage;
    });
    if (success){
         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> EmailConfirmationScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Welcome To", style: TextStyle(fontSize: 18),),
                  ],
                ),
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("QuizBit", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                  ],
                ),
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Learning Made Easy!", style: TextStyle(color: Colors.grey),),
                  ],
                ),
                SizedBox(height: 40,),
                Text("Please provide your info", style: TextStyle(fontSize: 16),),
                SizedBox(height: 15,),
                CustTextField("Enter Your name", nameController),
                SizedBox(height: 15,),
                CustTextField("Enter Your Email", emailController),
                SizedBox(height: 15,),
                CustTextField(
                  "Set Passowrd",
                  setPasswordController,
                  obsecureText: true,
                ),
                SizedBox(height: 15,),
                CustTextField(
                  "Confirm Password",
                  confirmPasswordController,
                  obsecureText: true,
                ),
                SizedBox(height: 15,),
                 ElevatedButton(onPressed: (){}, child: Text("Already A User")),
                 SizedBox(height: 25,),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(onPressed: (){}, child: Text("Create Account"))),
                   SizedBox(height: 10,),
                Text("By Continuing you are agree with ours Term & Conditions",textAlign: TextAlign.center,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
