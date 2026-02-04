import 'package:flutter/material.dart';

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
                _loginButton(),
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
      controller: null,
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
void _submitLogin(){
  //call all of the validator fucntion in the form
  //Certain current state is not going to be null
  if(_formKey.currentState!.validate()){
    final username = _usernameController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Login User $username')),
      );
  }
}

  
}
