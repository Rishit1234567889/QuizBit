import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quizbit/features/auth/auth_controller.dart';
import 'package:quizbit/features/auth/screens/email_confirmation.dart';
import 'package:quizbit/features/auth/screens/login.dart';
import 'package:quizbit/features/core/utils/snackbar_helper.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final _formKey =GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final setPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

   final AuthController _authController=AuthController();
  bool isLoading =false;
  String? err;

  Future<void> _signUp()async{
    SnackbarHelper.showInfo(context,"Logout is in process .....");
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
      SnackbarHelper.showSuccess(context,"Please confirm your email and login again");
         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> EmailConfirmationScreen()));
    }else {
      debugPrint("SIGNUP FAILED: $err");
      SnackbarHelper.showError(context, "Singup Failed with err: ${err}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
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

                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      hintText: "Enter Your Name",
                      border: OutlineInputBorder()
                    ),
                    validator: (value) {
                      if(value ==null || value.isEmpty){
                        return "Name cannot be Null";
                      }
                      if(value.length<3){
                        return "Provide valid name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter Your Email",
                      border: OutlineInputBorder()
                    ),
                    validator: (value) {
                      if(value ==null || value.isEmpty){
                        return "Email cannot be empty";
                      }
                      final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                      if(!emailRegex.hasMatch(value)){
                        return "Provide valid address";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: setPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Set Password",
                      border: OutlineInputBorder()
                    ),
                    validator: (value) {
                      if(value ==null || value.isEmpty){
                        return "Password cannot be empty";
                      }
                      if(value.length<6){
                        return "Password must be atleast 6 character";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15,),
                   SizedBox(height: 15,),
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Confirm Password",
                      border: OutlineInputBorder()
                    ),
                    validator: (value) {
                      if(value!=setPasswordController.text){
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15,),
                   ElevatedButton(onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
                   }, child: Text("Already A User")),
                   SizedBox(height: 25,),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(onPressed: isLoading?null: () async {
                      if(_formKey.currentState!.validate()){
                     await _signUp();
                    }else{
                     SnackbarHelper.showSuccess(context,"Please provide valid info");
                      print("VALIDATION FAILED");
                    }
                    }, child: isLoading ? CircularProgressIndicator(): Text("Create Account"))),
                     SizedBox(height: 10,),
                  Text("By Continuing you are agree with ours Term & Conditions",textAlign: TextAlign.center,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
