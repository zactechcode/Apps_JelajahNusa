import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apps_jelajahnusa/features/home/presentation/screens/home_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/my_tickets_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/tour_description_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/booking_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/payment_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/payment_success_screen.dart';
import 'package:apps_jelajahnusa/features/guide/presentation/screens/chat_screen.dart';
import 'package:apps_jelajahnusa/features/guide/presentation/screens/messages_screen.dart';
import 'package:apps_jelajahnusa/features/auth/presentation/screens/profile_screen.dart';
import 'package:apps_jelajahnusa/features/booking/presentation/screens/tiket_pdf_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('HomeScreen renders Beranda sections without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Beranda'), findsWidgets);
    expect(find.text('Halo, Jeki\nPetualang!'), findsOneWidget);
    expect(find.text('Destinasi Populer'), findsOneWidget);
    expect(find.text('Pemandu Lokal Terverifikasi'), findsOneWidget);
  });

  testWidgets('MyTicketsScreen renders Tiket Saya sections without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MyTicketsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Tiket Saya'), findsWidgets);
    expect(find.text('JELAJAHNUSA PASS'), findsOneWidget);
    expect(find.text('Tampilkan QR Layar Penuh'), findsOneWidget);

    await tester.tap(find.text('Riwayat Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('6 Petualangan Telah Selesai'), findsOneWidget);
  });

  testWidgets('Bihar booking flow screens render cleanly end-to-end',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        routes: {
          '/tickets': (_) => const MyTicketsScreen(),
          '/home': (_) => const HomeScreen(),
        },
        home: const TourDescriptionPage(
          title: 'Bromo Sunrise + Guide Jeep + TNBTS',
          pricePerPerson: 350000,
          imagePath: 'assets/images/featured_bromo.png',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bromo Sunrise + Guide Jeep + TNBTS'), findsOneWidget);
    expect(find.text('Pilih Tanggal & Pesan →'), findsOneWidget);

    // Navigate to BookingPage
    await tester.tap(find.text('Pilih Tanggal & Pesan →'));
    await tester.pumpAndSettle();
    expect(find.byType(BookingPage), findsOneWidget);
    expect(find.text('Pemesanan Tiket'), findsOneWidget);

    // Navigate to PaymentPage
    await tester.tap(find.text('Lanjut Pembayaran →'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentPage), findsOneWidget);
    expect(find.text('Pembayaran'), findsOneWidget);

    // Navigate to PaymentSuccessPage
    await tester.tap(find.text('Bayar Sekarang →'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentSuccessPage), findsOneWidget);
    expect(find.text('Pembayaran Berhasil! 🎉'), findsOneWidget);
  });

  testWidgets('Cholid ChatScreen & TiketScreen render without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: ChatScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Mas Rian'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: TiketScreen()));
    await tester.pumpAndSettle();
    expect(find.text('E-Tiket Resmi (PDF)'), findsOneWidget);
    expect(find.text('Unduh E-Tiket PDF'), findsOneWidget);
  });

  testWidgets('MessagesScreen & ProfileScreen render cleanly without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MessagesScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Pesan Terbaru'), findsOneWidget);
    expect(find.text('Rian Santoso'), findsWidgets);
    expect(find.text('Open Trip Kawah Ijen & Baluran'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Andi Pratama'), findsOneWidget);
    expect(find.text('AKTIVITAS SAYA'), findsOneWidget);
    expect(find.text('Keluar dari Akun'), findsOneWidget);
  });
}
