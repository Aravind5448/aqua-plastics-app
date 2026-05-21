import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/new_inspection_screen.dart';
import './models/inspection.dart';
import 'screens/report_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (_) {
    // Firebase not configured yet
  }
  runApp(const AquaPlasticsApp());
}

class AquaPlasticsApp extends StatelessWidget {
  const AquaPlasticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final firestore = FirestoreService();

    return MaterialApp(
      title: 'Aqua Plastics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(
              builder: (_) => LoginScreen(auth: auth),
            );
          case '/dashboard':
            return MaterialPageRoute(
              builder: (_) => DashboardScreen(firestore: firestore, auth: auth),
            );
          case '/new-inspection':
            return MaterialPageRoute(
              builder: (_) => NewInspectionScreen(firestore: firestore, auth: auth),
            );
          case '/view-report':
            final inspection = settings.arguments as Inspection;
            return MaterialPageRoute(
              builder: (_) => ReportScreen(inspection: inspection),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => LoginScreen(auth: auth),
            );
        }
      },
    );
  }
}
