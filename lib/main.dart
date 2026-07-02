import 'package:flutter/material.dart';
import 'package:interview_task/profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      title: 'Mobile_App',
      home: const HomeScreen() ,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Card"),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: ProfileCard(
            name: "Samyukthaa G S",
            designation: "Flutter Developer",
            avatarUrl: "",
            stats: const[
              ProfileStat(
                  title: "Likes",
                  value: "120",
              ),
              ProfileStat(
                title: "share",
                value: "150",
              ),
              ProfileStat(
                title: "comment",
                value: "100",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
