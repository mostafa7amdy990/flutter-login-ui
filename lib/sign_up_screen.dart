import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_level_1/login_page.dart';
import 'package:project_level_1/widgets/custom_text_field.dart';
import 'app_colors.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    TextEditingController firstName=TextEditingController();
    TextEditingController lastName=TextEditingController();
    TextEditingController userName=TextEditingController();
    TextEditingController password=TextEditingController();
    TextEditingController email=TextEditingController();
    TextEditingController confirmPassword=TextEditingController();
    return Stack(
      children: [
        Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 120,),
              Center(
                child:Text("Let’s Get Started!",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Colors.black,)
                )
                ,),
              SizedBox(height: 5,),
              Text("Create an account on MNZL to get all features",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                    color: Colors.black,)
              ),
              SizedBox(height: 30,),
              CustomTextField
                (controller:firstName,
                  hint: "First Name"),
              SizedBox(height: 30,),
              CustomTextField(controller: lastName, hint: "Last Name"),
              SizedBox(height: 30,),
              CustomTextField(controller: userName, hint: "User Name"),
              SizedBox(height: 30,),
              CustomTextField(controller: email, hint: "Email"),
              SizedBox(height: 30,),
              CustomTextField(controller: password, hint: "Password"),
              SizedBox(height: 30,),
              CustomTextField(controller: confirmPassword, hint: "Confirm Password"),
              SizedBox(height: 30,),
              Container(
                width: 199,
                height: 53,
                decoration: BoxDecoration(
                    boxShadow: [BoxShadow(
                      color: Colors.grey,
                      blurRadius: 80,
                      spreadRadius:1, )],
                    borderRadius: BorderRadius.circular(5),
                    gradient: LinearGradient(colors:[
                      AppColors.primary,
                      Colors.black87,
                    ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,

                    )
                ),
                child: Center(
                  child:Text("CREATE",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),
                  ),

                ),
              ),
              SizedBox(height: 50,),
              Row(
                children: [
                Text("Already have an account?",style: TextStyle(
                  fontSize: 18,
                ),),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(
                        builder: (c)=>LoginPage()));
                  },
                      child: Text("Login here",style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                        color: Colors.black,
                  ),))
              ],)
            ],
          ),
        ),
        )
      ],
    );
  }
}
