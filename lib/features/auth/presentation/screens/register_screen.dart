import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/app_preferences.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_login_buttons.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordObscured = true;
  bool _isAgreedToTerms = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    // Simpan status login setelah daftar berhasil
    await AppPreferences.setLoggedIn(true);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  void _navigateToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressHeader(),
              _buildPageTitles(),
              _buildFormFields(),
              _buildTermsCheckbox(),
              const SizedBox(height: 18),
              _buildRegisterButton(),
              const SizedBox(height: 18),
              _buildDivider(),
              const SizedBox(height: 16),
              SocialLoginButtons(
                onGoogleTap: () {
                  // Google register
                },
                onAppleTap: () {
                  // Apple register
                },
              ),
              const SizedBox(height: 24),
              _buildFooter(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // ─── 3-Segment Stepper Progress Bar (Step 3 of 3: all 3 filled) ───
  Widget _buildProgressHeader() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.progressTrack,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Page Titles ───
  Widget _buildPageTitles() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daftar Akun Untuk Perpetualang!',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              letterSpacing: -0.6,
              height: 32 / 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Buat akun gratis untuk kurasi rute & sewa pemandu lokal resmi.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Form Fields ───
  Widget _buildFormFields() {
    return Column(
      children: [
        AuthTextField(
          label: 'Nama Lengkap',
          hintText: 'e.g. Nama Lengkap',
          iconPath: 'assets/icons/ic_user.svg',
          controller: _fullNameController,
          backgroundColor: Colors.white,
        ),
        const SizedBox(height: 14),
        AuthTextField(
          label: 'Alamat Email',
          hintText: 'name@gmail.com',
          iconPath: 'assets/icons/ic_mail.svg',
          controller: _emailController,
          backgroundColor: Colors.white,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        AuthTextField(
          label: 'Nomor WhatsApp / HP',
          hintText: '0812-3456-7890',
          iconPath: 'assets/icons/ic_phone.svg',
          controller: _phoneController,
          backgroundColor: Colors.white,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 14),
        AuthTextField(
          label: 'Kata Sandi',
          hintText: '••••••••••••',
          iconPath: 'assets/icons/ic_lock_auth.svg',
          controller: _passwordController,
          obscureText: _isPasswordObscured,
          backgroundColor: Colors.white,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                _isPasswordObscured = !_isPasswordObscured;
              });
            },
            child: SvgPicture.asset(
              'assets/icons/ic_eye.svg',
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(
                _isPasswordObscured ? AppColors.textMuted : AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Terms Checkbox ───
  Widget _buildTermsCheckbox() {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isAgreedToTerms = !_isAgreedToTerms;
          });
        },
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: _isAgreedToTerms ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(5),
                border: _isAgreedToTerms
                    ? null
                    : Border.all(color: AppColors.inputBorder, width: 1.5),
              ),
              child: _isAgreedToTerms
                  ? Center(
                      child: SvgPicture.asset(
                        'assets/icons/ic_check_white.svg',
                        width: 11,
                        height: 11,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Saya setuju dengan Syarat, Ketentuan & Privasi Jelajah Nusa',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBody,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Register CTA Button ───
  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryGradientEnd],
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _handleRegister,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Daftar Akun Sekarang',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              'assets/icons/ic_arrow_right_auth.svg',
              width: 18,
              height: 18,
            ),
          ],
        ),
      ),
    );
  }

  // ─── Divider ───
  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: Color(0xFFE0E8F0),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'atau daftar dengan',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textMuted,
            ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: Color(0xFFE0E8F0),
            thickness: 1,
          ),
        ),
      ],
    );
  }

  // ─── Footer: Sudah punya akun? Masuk Sekarang ───
  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Sudah punya akun? ',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textMuted,
          ),
        ),
        GestureDetector(
          onTap: _navigateToLogin,
          child: Text(
            'Masuk Sekarang',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
