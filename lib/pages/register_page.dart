import 'package:flutter/material.dart';
import 'package:point_of_sale/components/app_button.dart';
import 'package:point_of_sale/components/app_textfield.dart';
import 'package:point_of_sale/theme/colors_theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  // CONTROLLER VARIABLE UNTUK INPUT FIELD
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();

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
                    "Let's Create an",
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
                    'Buat akun lalu mulai gunakan',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'aplikasi untuk kelola',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'pesananmu.',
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
                          hintText: "Username",
                          controller: usernameController,
                          keyboardType: TextInputType.text,                          
                        ),
                        const SizedBox(height: 10),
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
                        // BUTTON LOGIN
                        AppButton(
                          text: "Register",
                          onPressed: () {
                            // NANTI BISA DIISI AUTH SUPABASE DISINI
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Register pressed")),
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
                            Navigator.pushNamed(context, '/login_page');
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Sudah punya akun? Ayo Login!",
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