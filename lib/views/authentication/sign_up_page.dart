import 'package:flutter/material.dart';

import 'package:task_mate/components/email_input.dart';
import 'package:task_mate/components/password_input.dart';
import 'package:task_mate/components/login_button.dart';

import 'package:task_mate/util/auth_validator.dart';

import 'package:task_mate/services/auth_service.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
    final AuthService _authService = AuthService();

    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _confirmPasswordController = TextEditingController();
    final _formKey = GlobalKey<FormState>();
    bool _isLoading = false;

    @override
    void dispose() {
        _emailController.dispose();
        _passwordController.dispose();
        _confirmPasswordController.dispose();
        super.dispose();
    }

    void _signup() async {
        if (_formKey.currentState!.validate()) {
            
            // Show loading indicator
            setState(() {
                _isLoading = true;
            });

            try{
                await _authService.register(
                    _emailController.text.trim(), 
                    _passwordController.text,
                );

            }catch(e){
                // Show error message
                if(mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Register failed!'),
                            backgroundColor: const Color(0xFFFF0000),
                            behavior: SnackBarBehavior.floating,
                        ),
                    );
                }
                print('Register with email error: $e');

            }finally{
                setState(() {
                    _isLoading = false;
                });
            }

        }else {
            // Show error message
            if(mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please fill in the email and password correctly.'),
                        backgroundColor: Color(0xFFFF0000),
                        behavior: SnackBarBehavior.floating,
                    ),
                );
            }
        }
    }

    @override
    Widget build(BuildContext context) {
        return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
                key: _formKey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        //Email Component
                        EmailInput(
                            controller: _emailController,
                            validator: (value) => AuthValidator.emailValidator(value),
                        ),

                        const SizedBox(height: 16), //padding between email and password inputs

                        //Password Component
                        PasswordInput(
                            labelText: 'Password',
                            controller: _passwordController,
                            validator: (value) => AuthValidator.passwordValidator(value),
                        ),

                        const SizedBox(height: 16), //padding between password and password confirmation inputs

                        PasswordInput(
                            labelText: 'Confirm Password',
                            controller: _confirmPasswordController,
                            validator: (value) => AuthValidator.confirmPasswordValidator(value, _passwordController.text),
                        ),

                        const SizedBox(height: 24), //padding between password confirmation and sign up button

                        //Sign Up Button Component
                        LoginButton(
                            onPressed: _signup,
                            isLoading: _isLoading,
                            text: 'Sign Up',
                        ),
                    ],
                ),
            ),
        );
    }
}