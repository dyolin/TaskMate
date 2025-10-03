import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:task_mate/services/notification_service.dart';
import 'package:task_mate/services/auth_service.dart';
import 'package:task_mate/cubit/note_cubit.dart';

import 'package:task_mate/views/authentication/login_page.dart';
import 'package:task_mate/views/note/home_page.dart';

import 'package:task_mate/theme/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  try{
    await Firebase.initializeApp();
  } catch(e) {
    print("Firebase initialization error: $e");
  }

  await NotificationService().initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => NotesCubit(),
        ),
      ],

      child: MaterialApp(
        title: 'Task Mate',
        theme: AppTheme.lightTheme,

        home: StreamBuilder<User?>(
          stream: AuthService().userChanges,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            
            if (snapshot.hasData) {
              return const HomePage(); // user logged in
            } else {
              return const LoginPage(); // user not logged in
            }
          },
        ),

        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
