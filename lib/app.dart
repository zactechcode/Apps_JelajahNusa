import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/profile_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';
import 'features/booking/presentation/screens/my_tickets_screen.dart';
import 'features/booking/presentation/screens/tiket_pdf_screen.dart';
import 'features/booking/presentation/screens/tour_description_screen.dart';
import 'features/guide/presentation/screens/chat_screen.dart';
import 'features/guide/presentation/screens/messages_screen.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/home/presentation/screens/onboarding_preference_screen.dart';
import 'features/home/presentation/screens/onboarding_role_screen.dart';
import 'features/home/presentation/screens/splash_screen.dart';
import 'features/safety/presentation/screens/titik_kumpul_screen.dart';

class JelajahNusaApp extends StatelessWidget {
  const JelajahNusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingPreferenceScreen(),
        '/role': (_) => const OnboardingRoleScreen(),
        '/register': (_) => const RegisterScreen(),
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
        '/tickets': (_) => const MyTicketsScreen(),
        '/messages': (_) => const MessagesScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/tour-detail': (_) => const TourDescriptionPage(
              title: 'Bromo Sunrise + Guide Jeep + TNBTS',
              pricePerPerson: 350000,
              imagePath: 'assets/images/featured_bromo.png',
            ),
        '/titik-kumpul': (_) => const TitikKumpulScreen(),
        '/chat': (_) => const ChatScreen(),
        '/tiket-pdf': (_) => const TiketScreen(),
      },
    );
  }
}
