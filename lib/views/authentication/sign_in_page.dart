import 'package:flutter/material.dart';

import 'package:task_mate/components/email_input.dart';
import 'package:task_mate/components/password_input.dart';
import 'package:task_mate/components/login_button.dart';

import 'package:task_mate/util/auth_validator.dart';

import 'package:task_mate/services/auth_service.dart';

class SignIn extends StatefulWidget {
    const SignIn({super.key});

    @override
    State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
    final AuthService _authService = AuthService();

    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _formKey = GlobalKey<FormState>();
    bool _isLoading = false;

    @override
    void dispose() {
        _emailController.dispose();
        _passwordController.dispose();
        super.dispose();
    }

    Future<void> _login() async {
        if (_formKey.currentState!.validate()) {
            
            // Show loading indicator
            setState(() {
                _isLoading = true;
            });

            try{
                await _authService.login(
                    _emailController.text.trim(), 
                    _passwordController.text,
                );

            }catch(e){
                // Show error message
                if(mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Login failed!'),
                            backgroundColor: const Color(0xFFFF0000),
                            behavior: SnackBarBehavior.floating,
                        ),
                    );
                }
                print('Login with email error: $e');

            }finally{
                setState(() {
                    _isLoading = false;
                });
            }

        }else{
            // Show validation error
            if(mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please fill in the email and password correctly!'),
                        backgroundColor: Color(0xFFFF0000),
                        behavior: SnackBarBehavior.floating,
                    ),
                );
            }
        }
    }

    Future<void> _googleSignIn() async {
        setState(() {
            _isLoading = true;
        });

        try{
            await _authService.signInWithGoogle();

        }catch(e){
            // Show error message
            if(mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Google Sign-In failed!'),
                        backgroundColor: const Color(0xFFFF0000),
                        behavior: SnackBarBehavior.floating,
                    ),
                );
            }
            print('Google Sign-In error: $e');

        }finally{
            setState(() {
                _isLoading = false;
            });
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
                            validator:(value) => AuthValidator.passwordValidator(value),
                        ),

                        const SizedBox(height: 24), //padding between password and login button

                        //Login Button Component
                        LoginButton(
                            onPressed: _login,
                            isLoading: _isLoading,
                            text: 'Log In',
                        ),

                        const SizedBox(height: 16), //padding between login button and Forgot Password link

                        LoginButton(
                            onPressed: () {
                                // Handle Google Sign-In
                                _authService.signInWithGoogle().catchError((e) {
                                    if(mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                                content: Text('Google Sign-In failed: $e'),
                                                backgroundColor: const Color(0xFFFF0000),
                                                behavior: SnackBarBehavior.floating,
                                            ),
                                        );
                                    }
                                });
                            },
                            isLoading: false,
                            text: 'Sign In with Google',
                        )
                    ],
                ),
            ),
        );
    }
}
