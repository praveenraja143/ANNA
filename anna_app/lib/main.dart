/// 🤖 A.N.N.A. — Advanced Neural Network Assistant
/// Main entry point for the mobile app.
/// 
/// Like J.A.R.V.I.S. for Iron Man, ANNA is YOUR personal AI assistant!
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/theme.dart';
import 'providers/chat_provider.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style (status bar)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AnnaTheme.darkSurface,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Force portrait mode
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const AnnaApp());
}

class AnnaApp extends StatelessWidget {
  const AnnaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
      ],
      child: MaterialApp(
        title: 'A.N.N.A.',
        debugShowCheckedModeBanner: false,
        theme: AnnaTheme.darkTheme.copyWith(
          textTheme: GoogleFonts.outfitTextTheme(
            AnnaTheme.darkTheme.textTheme,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
