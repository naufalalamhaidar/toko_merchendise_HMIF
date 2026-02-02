import 'package:flutter/widgets.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toko_merchendise_hmif/database/user_helper.dart';
import 'package:toko_merchendise_hmif/models/user.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserController {
  final dbHelper = UserDatabaseHelper.instance;

  Future<String> registerUser(User user) async {

    String message = 'Registration Failed';
    int countUser = await dbHelper.countDataUser();

    user.id = countUser + 1;

    final userMap = {
      'id' : user.id,
      'nama': user.nama,
      'email': user.email,
      'password': user.password,
    };
    int rowAfected = await dbHelper.insertUser(userMap);

    if (rowAfected > 0) {
      message = 'Registration Successful';
    }
    return message;
  }

  Future<String> loginwithApi(String email, String password) async {
    String message = 'Login Failed';

    final response = http.post(
        Uri.parse('https://10.2.20.23/api_toko_HMIF/login.php'),
        body: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> json = jsonDecode(response.body);
        if (json['status'] == 'sukses') {
          message = "Login Successful";
          final pref = await SharedPreferences.getInstance();
          await pref.setString('nama', json['data']['nama']);
          await pref.setString('email', json['data']['email']);
        } else {
          message = json['message'];
        }
      }

    return message;
  }



  Future<String> loginUser(User user) async {
    String message = 'Login Failed';
    final existingUser = await dbHelper.queryUserByEmail(user.email);

    if (existingUser != null) {
      if (existingUser['password'] == user.password) {
        message = 'Login Successful';
        final pref = await SharedPreferences.getInstance();
        await pref.setInt('nama', existingUser['nama']);
        await pref.setString('email', existingUser['email']);
      } else {
        message = 'Incorrect Password or Email';
      }
    } else {
      message = 'User Not Found';
    }
    
    return message;
  } 

  Future<bool> get checkSession async {
    final pref = await SharedPreferences.getInstance();
    return pref.containsKey('email');
      
  }

  Future<void> logout() async {}
}

extension on Future<Response> {
  get statusCode => null;
  
  String get body => '';
}

