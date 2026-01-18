import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart'; // 🔥 untuk inisialisasi locale
import 'core/constants.dart';
import 'screens/auth/login_screen.dart';
import 'providers/cart_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 Inisialisasi locale Indonesia
  await initializeDateFormatting('id_ID', null);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MamsJewelryApp(),
    ),
  );
}

class MamsJewelryApp extends StatelessWidget {
  const MamsJewelryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: kAppName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryGold),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
