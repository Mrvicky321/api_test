
import 'package:api_test/profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth_helper.dart';
import 'login_screen.dart';

class AuthProvider extends ChangeNotifier {
  var firstNameController = TextEditingController();
  var latsNameController = TextEditingController();
  var numberController = TextEditingController();
  var addressController = TextEditingController();
  var genderController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  String firstName = "";
  String lastName = "";
  String number = "";
  String address = "";
  String gender = "";
  String email = "";
  String password = "";

  bool obscurePassword = true;

  Future<void> loginNow(BuildContext context) async {
    var data = {
      "email": emailController.text,
      "password": passwordController.text,
    };

    var res = await AuthHelper.login(data);

    if (res != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Successfully")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Failed")));
    }

    var sharePreference = await SharedPreferences.getInstance();
    var email = sharePreference.getString("email");
    var password = sharePreference.getString("password");
    if (email == emailController.text.trim() &&
        password == passwordController.text.trim()) {
      sharePreference.setBool("login_status_key", true);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen()),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Successful")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Failed")));
    }
  }

  signupNow(BuildContext context) async {
    var data = {
      "address": addressController.text,
      "email": emailController.text,
      "password": passwordController.text,
      "number": numberController.text,
      "gender": genderController.text,
      "first_name": firstNameController.text,
      "last_name": latsNameController.text,

    };
    var res = await AuthHelper.signup(data);
    if (res != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("SignUp Successfully")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("SignUp Failed")));
    }

    try {
      var sharePreference = await SharedPreferences.getInstance();
      await sharePreference.setString(
        "first_name",
        firstNameController.text.toString(),
      );
      await sharePreference.setString(
        "last_name",
        latsNameController.text.toString(),
      );
      await sharePreference.setString(
        "number",
        numberController.text.toString(),
      );
      await sharePreference.setString(
        "address",
        addressController.text.toString(),
      );
      await sharePreference.setString(
        "gender",
        genderController.text.toString(),
      );
      await sharePreference.setString("email", emailController.text.toString());
      await sharePreference.setString(
        "password",
        passwordController.text.toString(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
      // ScaffoldMessenger.of(
      //   context,
      // ).showSnackBar(SnackBar(content: Text("Registration Successful!")));
    } catch (_) {
      // ScaffoldMessenger.of(
      //   context,
      // ).showSnackBar(SnackBar(content: Text("Registration failed!")));
    }
  }

  getData() async {
    var sharePreference = await SharedPreferences.getInstance();
    firstName = sharePreference.getString("first_name").toString();
    lastName = sharePreference.getString("last_name").toString();
    number = sharePreference.getString("number").toString();
    address = sharePreference.getString("address").toString();
    gender = sharePreference.getString("gender").toString();
    email = sharePreference.getString("email").toString();
    password = sharePreference.getString("password").toString();

    notifyListeners();
  }

  updatePasswordShowHide() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }
}