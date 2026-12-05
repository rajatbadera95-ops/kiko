import 'package:flutter/material.dart';
import 'models/mock_data.dart';
import 'screens/splash_screen.dart';
import 'package:kiko_client/kiko_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

const String kServerUrl = String.fromEnvironment('SERVER_URL', defaultValue: 'http://10.0.2.2:8080/');

var client = Client(kServerUrl)
  ..connectivityMonitor = FlutterConnectivityMonitor();


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
  runApp(const KikoApp());
}

class KikoApp extends StatefulWidget {
  const KikoApp({super.key});

  @override
  State<KikoApp> createState() => _KikoAppState();
}

class _KikoAppState extends State<KikoApp> {
  final CartController _cartController = CartController();

  @override
  void dispose() {
    _cartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kiko Food Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF523B),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}
