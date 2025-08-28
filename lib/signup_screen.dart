import 'package:api_test/auth_provider.dart';
import 'package:api_test/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  TextEditingController addressController = TextEditingController();
  TextEditingController agent_idController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController fcm_tokenController = TextEditingController();
  TextEditingController first_nameController = TextEditingController();
  TextEditingController last_nameController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController new_userController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController other_referral_codeController = TextEditingController();
  TextEditingController referral_codeController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController typeController = TextEditingController();




  @override
  Widget build(BuildContext context) {

    var provider =Provider.of<AuthProvider>(context,listen: false);


    return Scaffold(body: ListView(children: [
      CircleAvatar(radius: 120,child: Icon(Icons.person),),

      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.addressController,decoration: InputDecoration(hintText: "Address"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter the address";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.numberController,decoration: InputDecoration(hintText: "Number"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter number";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.genderController,decoration: InputDecoration(hintText: "Gender"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter Gender";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.numberController,decoration: InputDecoration(hintText: "Number"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter the Number";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.firstNameController,decoration: InputDecoration(hintText: "firstName"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter firstName";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.passwordController,decoration: InputDecoration(hintText: "password"),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter password";
          }
        },),
      ),
      SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.latsNameController,decoration: InputDecoration(hintText:"latsName" ),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter the latsName";
          }
        },),
      ),
      SizedBox(height: 20,),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(controller: provider.emailController,decoration: InputDecoration(hintText:"Email" ),validator: (value) {
          if(value!.isNotEmpty){
            return "Please enter the email";
          }
        },),
      ),
      SizedBox(height: 20,),


      ElevatedButton(onPressed: () {

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
      }, child: Text("Signup Now"))
    ],),);
  }
}
