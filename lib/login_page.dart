import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:project_level_1/app_colors.dart';
import 'package:project_level_1/sign_up_screen.dart';
import 'package:project_level_1/widgets/custom_text_field.dart';
import 'package:project_level_1/widgets/logo.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPage();
}
class _LoginPage extends State<LoginPage>{
  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController userName=TextEditingController();
    TextEditingController password=TextEditingController();
    return Stack(
      children: [
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 160,),
                Center(child: LogoText()),
                SizedBox(height: 20,),
                Text("Welcome back!",style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ) ),
                SizedBox(height: 15,),
                Text("Log in to existing LOGO account",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.normal,
                      fontSize: 18,
                      color: Colors.black,)),
                SizedBox(height: 50,),
                CustomTextField(
                    controller: userName,
                    hint:"Username",),
                SizedBox(height: 20,),
                CustomTextField(
                  controller: password,
                  hint:"Password",),
                SizedBox(height: 8,),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text("Forgot Password?",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.normal,
                        fontSize: 18,
                        color: Colors.black,)),
                ),
                SizedBox(height: 70,),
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
                    child:Text("LOG IN",
                       style: TextStyle(
                             fontSize: 16,
                         fontWeight: FontWeight.bold,
                                color: Colors.white
                          ),
                      ),

                  ),
                ),
                SizedBox(height: 20,),
                Text("Or Sign In with",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    )
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Ionicons.logo_facebook,color: Colors.blue.shade900,size: 30,),
                    SizedBox(width: 20,),
                    Icon(Ionicons.logo_google,color: Colors.red,size: 30,),
                    SizedBox(width: 20,),
                    Icon(Ionicons.logo_apple,size: 30,),
                  ],
                ),
                SizedBox(height: 20,),
               Row(mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Text("Don’t have an account?",
                       style: GoogleFonts.inter(
                         fontWeight: FontWeight.normal,
                         fontSize: 14,
                       )
                   ),
                   TextButton(onPressed:(){
                         Navigator.push(context,MaterialPageRoute(
                         builder: (c)=>SignUpScreen()));
                   },
                       child: Text("Sign up",
                       style: GoogleFonts.inter(
                         fontWeight: FontWeight.bold,
                         fontSize: 15,
                       )
                   )
                   )

                 ],
               )
              ],
            ),
          ),
        ),
        Positioned( right: 5,
            child: SvgPicture.asset("assets/images/Rectangle 12.svg")),
        Positioned(
            child:
            SvgPicture.asset("assets/images/Rectangle 11.svg")),
      ],
    );
  }
}
