import 'package:flutter/material.dart';
import 'package:point_of_sale/pages/login_page.dart';
import 'package:point_of_sale/pages/register_page.dart';
import 'package:point_of_sale/pages/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Point of Sale',
      theme: ThemeData(                
        useMaterial3: true,
        fontFamily: 'Poppins'
      ),      
      initialRoute: '/welcome_page', 
      routes: {
        '/welcome_page': (context) => const WelcomePage(),
        '/login_page': (context) => const LoginPage(),  
        '/register_page' : (context) => const RegisterPage()
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});  
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Hello"),
      ),
    );
  }
  
}