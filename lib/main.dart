import 'package:flutter/material.dart';
import 'package:toko_merchendise_hmif/controller/userController.dart';
import 'package:toko_merchendise_hmif/views/home.dart';
import 'package:toko_merchendise_hmif/views/login.dart';
import 'package:toko_merchendise_hmif/views/register.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Merchandise HMIF',
     theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: session(),
    );
  }

  Widget session(){
     UserController userController = UserController();
     userController.checkSession.then((isLoggedIn) {
    if (isLoggedIn) {
      return HomeScreen();
    }
      return LoginScreen();
  });
  return LoginScreen();
  }
}


