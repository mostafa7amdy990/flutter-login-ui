import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_level_1/login_page.dart';
import 'widgets/logo.dart' show LogoText;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(
        Duration(seconds: 4),
        ()=>Navigator.push(context, MaterialPageRoute(
            builder:(c)=> LoginPage())),
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 115,),
                LogoText(),
                SizedBox(height: 45,),
                Image.asset("assets/images/vector2.jpg",width: 900,),
                SizedBox(height: 20,),
                Text("LOREM IPSUM ",style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,)
                ),
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Lorem Ipsum is a dummy text \n       used as placeholder",
                          style: GoogleFonts.inter(
                      fontWeight: FontWeight.normal,
                        fontSize: 18,
                          color: Colors.black,)
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),

        Positioned(
          top: 0,
            bottom: 560,
            left: 50,
            child: SvgPicture.asset("assets/images/Line.svg")
        ),
        Positioned(
            top: 345,
            bottom:555,
            left: 12,
            child: SvgPicture.asset("assets/images/Light.svg")
        ),
        Positioned(
            top: 0,
            bottom: 685,
            left: 100,
            child: SvgPicture.asset("assets/images/Line.svg")
        ),
        Positioned(
            top: 275,
            bottom:625,
            left: 61,
            child: SvgPicture.asset("assets/images/Light.svg")
        ),
      ],
    );
  }
}

