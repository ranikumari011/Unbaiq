import 'package:flutter/material.dart';
import 'package:trion_global_ui/screen/walkthrough_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WalkthroughScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC8DEF2),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Image.asset(
                "assets/image/Rectangle 1.png",
                width: size.width * 0.65,
                height: size.width * 0.45,
                fit: BoxFit.contain,
              ),
              // Text.rich(
              //   TextSpan(
              //     text: "INSTA",
              //     style: TextStyle(
              //       fontSize: size.width * 0.07,
              //       fontWeight: FontWeight.bold,
              //       color: Colors.blue[900],
              //     ),
              //     children: [
              //       TextSpan(
              //         text: "KARE",
              //         style: TextStyle(
              //           fontSize: size.width * 0.07,
              //           fontWeight: FontWeight.bold,
              //           color: Colors.teal,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              // const SizedBox(height: 4),
              // Text(
              //   "SOLUTION | SPEED | SMILE",
              //   style: TextStyle(
              //     fontSize: size.width * 0.035,
              //     color: Colors.grey[700],
              //     letterSpacing: 1,
              //   ),
              // ),
              SizedBox(height: size.height * 0.01),
              Transform.translate(offset: Offset(15, -50),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.1,
                      vertical: size.height * 0.014,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                    elevation: 3,
                  ),
                  onPressed: () {
                  },
                  child: Text(
                    "Service Support",
                    style: TextStyle(
                      fontSize: size.width * 0.045,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
