import 'package:flutter/material.dart';
import 'package:point_of_sale/components/auto_image_slider.dart';
import 'package:point_of_sale/theme/colors_theme.dart';
import 'package:point_of_sale/components/app_button.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>{
  final List<String> welcomeImageList = [
    "assets/images/welcome_page_1.jpg",
    "assets/images/welcome_page_2.jpg",
    "assets/images/welcome_page_3.jpg",
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Center(          
          child : Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(            
              mainAxisSize: MainAxisSize.min, 
              children: [
                // IMAGE SLIDER
                AutoImageSlider(imageList: welcomeImageList),          
                const SizedBox(height: 20),
                // TEXT WELCOME
                Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Login or Register',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18,),
                // TEXT SUB WELCOME
                Text(
                  'Mulai dengan buat akun baru atau login',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  'jika anda sudah punya akun.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20,),
                // BUTTON LOGIN
                AppButton(
                  text: "Login",
                  onPressed: () {
                    Navigator.pushNamed(context, '/login_page');
                  },
                  color: Colors.blue,
                  type: AppButtonType.filled,
                  width: double.infinity,
                ),
                const SizedBox(height: 10,),
                // BUTTON REGISTER
                AppButton(
                  text: "Register",
                  onPressed: () {
                    Navigator.pushNamed(context, '/register_page');
                  },
                  color: Colors.blue,
                  type: AppButtonType.outlined,
                  width: double.infinity,                
                )
              ],
            ),
          )
        ),
      )
    );
  }
} 
