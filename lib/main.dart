import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/yesie_order_provider.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const YesieOrderApp());
}

class YesieOrderApp extends StatelessWidget {
  const YesieOrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5C7A67),
      primary: const Color(0xFF4F6D5A),
      secondary: const Color(0xFF8C6249),
      surface: const Color(0xFFFCF8F5),
    );

    return ChangeNotifierProvider<YesieOrderProvider>(
      create: (_) => YesieOrderProvider()..loadAllData(),
      child: MaterialApp(
        title: 'YesieOrder',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: colorScheme,
          scaffoldBackgroundColor: const Color(0xFFFCF8F5),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.brown.shade100),
            ),
          ),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}