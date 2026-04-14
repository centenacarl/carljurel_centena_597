import 'package:flutter/material.dart';
import 'package:modelhandler/screen/login_screen.dart';
import 'package:modelhandler/student_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://suognhjnjtuphughtfzj.supabase.co",
    anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN1b2duaGpuanR1cGh1Z2h0ZnpqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzI0ODk4NzgsImV4cCI6MjA4ODA2NTg3OH0.pWXh7WRcCa2oQjbJGWHAdc3kV3zLYedF03Raodt6tfw",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}
