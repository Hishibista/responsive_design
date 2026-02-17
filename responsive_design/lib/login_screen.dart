import 'dart:io';

import 'package:flutter/material.dart';
import 'package:responsive_design/auth_service.dart';
import 'package:responsive_design/profile_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _passHidden = true;
//THERE COULD BE MULTIPLE FORMS. 
//This Assigns a unique key to each form. 
//also it calls the validatpr fucntion
// from each field in the form
  final _formKey = GlobalKey<FormState>();

  // object used for extracting data from fields 
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false; //spinning circle feedback
  final _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        //this center centers horizontally
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Form(
            key: _formKey, //ID for particular form
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, //centers vertically
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const SizedBox(height: 20),
                _username(),
                const SizedBox(height: 20),
                _password(),
                const SizedBox(height: 20), 

                // show a spinning circle while logging in
                _isLoading ? const CircularProgressIndicator() : _loginButton(),
              ]
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return const Text(
      'Welcome Back',
      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      textAlign: TextAlign.center,
    );
  }

  Widget _username() {
    return TextFormField(
      controller: _usernameController, //To Do
      decoration: const InputDecoration(
        labelText: 'Username',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.person),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty){
          return 'Please enter your username';
        }
        return null;
      },
    );
  }

  Widget _password() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _passHidden,
      decoration: InputDecoration(
        labelText: 'Password',
        border: const OutlineInputBorder(),
        prefixIcon: Icon(Icons.lock),
        suffixIcon: IconButton(
          icon: Icon(_passHidden ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              _passHidden = !_passHidden;
            });
          },
        ),
      ),
      validator: null, //TO DO 
    );
  }
  //login button
  Widget _loginButton(){
    return ElevatedButton(
      onPressed: _submitLogin, 
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: const Text('LogIn'),
      );
} 
void _submitLogin()async{
  if(!_formKey.currentState!.validate()) return;

  // start spinning the progress indicator
  setState(() =>_isLoading = true);

  final email = _usernameController.text; 
  final password = _passwordController.text;

  try{
    await _authService.signIn(email: email, password: password);

    //from the inherited state we can check to make sure the
    // signing widget is still on the screen
    if(!mounted) return; //TO DO signout 

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const ProfileCard()),
    );
  }
  catch(e){
    if(!mounted)return; //TODO error popup (Toast)

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.toString()),
        backgroundColor: Colors.red,
        ),
    );
  }
  finally{
    setState(() => _isLoading = false);      
  }

  
  }// _submitlogin
}

  

