import 'package:ecommerce/Home/pages/product_wrapper.dart';
import 'package:ecommerce/auth_pages/signup_screen.dart';
import 'package:flutter/material.dart';

import '../auth/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../auth/auth_state.dart';
import '../validation/validation.dart';
class LoginScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(

      appBar: AppBar(


        title: const Text("Sign In"),
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
          if (state is AuthSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ProductWrapper()),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child:Form(
                  key: _formKey,

                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.w500,

                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Login Here',
                        style: TextStyle(
                          fontSize: 18,

                        ),
                      ),
                      const SizedBox(height: 40),
                      TextFormField(
                        controller: _emailController,
                        validator: Validation.validateEmail,
                        onFieldSubmitted: (_) => focusNode.requestFocus(),
                        keyboardType: TextInputType.emailAddress,
                        // style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            // borderSide: const BorderSide(color: Colors.black),
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          labelText: "Email",
                          // labelStyle: const TextStyle(color: Colors.black),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _passController,
                        validator: Validation.validatePassword,
                        focusNode: focusNode,
                        obscureText: true,
                        keyboardType: TextInputType.visiblePassword,
                        // style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            // borderSide: const BorderSide(color: Colors.black),
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          labelText: "Password",
                          // labelStyle: const TextStyle(color: Colors.black),
                        ),
                      ),
                      const SizedBox(height: 50),
                      SizedBox(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 1.5,
                        child: ElevatedButton(
                          onPressed: (state is AuthLoading)
                              ? null
                              : () {
                            if(_formKey.currentState!.validate()){
                              context.read<AuthCubit>().login(
                                _emailController.text.trim(),
                                _passController.text.trim(),
                              );
                            }
                          },
                          child: (state is AuthLoading)
                              ? const CircularProgressIndicator()
                              : Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 18,
                                color: isDark?Colors.white:Colors.black
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text("OR"),
                      const SizedBox(height: 20),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SignupScreen()),
                          );
                        },
                        child:
                        Text("Create Account", style: TextStyle(fontSize: 18 ,color: isDark?Colors.white:Colors.black)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
