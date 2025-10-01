import 'package:flutter/material.dart';
import 'package:point_of_sale/components/app_button.dart';
import 'package:point_of_sale/components/app_textfield.dart';
import 'package:point_of_sale/theme/colors_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // CONTROLLER VARIABLE UNTUK INPUT FIELD
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Login to Your',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),              
                  Text(
                    'Account',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Login dan mulai kelola',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'pesananmu sekarang.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 20,),
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // INPUT EMAIL 
                        AppTextField(
                          hintText: "Email Address",
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 10),

                        // INPUT PASSWORD
                        AppTextField(
                          hintText: "Password",
                          controller: passwordController,
                          keyboardType: TextInputType.visiblePassword,
                          isPassword: true,
                        ),
                        const SizedBox(height: 20),

                        // LUPA PASSWORD
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Forget Password pressed")),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Lupa password!",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.tertiaryColor,                              
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ],
                          )
                        ),

                        SizedBox(height: 10,),
                        // BUTTON LOGIN
                        AppButton(
                          text: "Login",
                          onPressed: () {
                            // NANTI BISA DIISI AUTH SUPABASE DISINI
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Login pressed")),
                            );
                          },
                          color: Colors.blue,
                          type: AppButtonType.filled,
                          width: double.infinity,
                          height: 40,
                          rounded: 10,
                        ),
                        const SizedBox(height: 10),

                        // DIVIDER
                        const Row(
                          children: [
                            Expanded(child: Divider(thickness: 1)),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                "OR",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(child: Divider(thickness: 1)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        AppButton(
                          text: "Login with Google",
                          type: AppButtonType.outlined,
                          color: AppColors.tertiaryColor, 
                          textColor: Colors.black, 
                          icon: Image.asset(
                            "assets/images/google.png", 
                            height: 20,
                            width: 20,
                          ),
                          height: 40,
                          onPressed: () {
                            // ACTION BUTTON GOOGLE
                          },
                        ),
                        SizedBox(height: 10,),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/register_page');
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Belum punya akun? Ayo daftar!",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.tertiaryColor,                              
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ],
                          )
                        )
                      ],
                    )
                  ),
                ],
              ),
            )
          ),
        ),
      );
  }
}