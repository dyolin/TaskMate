import 'package:flutter/material.dart';
import 'sign_in_page.dart';
import 'sign_up_page.dart';

class LoginPage extends StatelessWidget {
    const LoginPage({super.key});

    @override
    Widget build(BuildContext context) {
        return DefaultTabController(
            length: 2,
            child: Scaffold(
                backgroundColor: Colors.grey[50],
                body: SafeArea(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                            Column(
                                children: [
                                    const SizedBox(height: 60), //padding between top and title

                                    //Logo and Title
                                    Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            color: const Color(0xFFFFCC00),
                                            borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: const Icon(
                                            Icons.task_alt,
                                            color: Colors.white,
                                            size: 40,
                                        ),
                                    ),
                                    const SizedBox(height: 24),
                                    const Text(
                                        'Task Mate',
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFFFCC00)
                                        ),
                                    ),

                                    const SizedBox(height: 8),
                                    Text(
                                        'Create an account or Sign In to continue',
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey[600]
                                        ),
                                    ),
                                ]
                            ),

                            const SizedBox(height: 48), //padding between title and email inputs

                            //TabBar for switching between login and sign up
                            TabBar(
                                labelColor: Color(0xFFFFCC00),
                                unselectedLabelColor: Colors.grey[600],
                                indicatorColor: Color(0xFFFFCC00),
                                tabs: [
                                    Tab(text: 'Sign In'),
                                    Tab(text: 'Sign Up'),
                                ],
                            ),

                            const SizedBox(height: 24), //padding between tab bar and content

                            Expanded(
                                child: TabBarView(
                                    children: [
                                        SignIn(),
                                        SignUp(),
                                    ]
                                )
                            )
                        ]
                    )
                )
            )
        );
    }
}