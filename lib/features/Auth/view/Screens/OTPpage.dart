import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:start/features/Auth/Bloc/bloc/auth_bloc.dart';
import 'package:start/features/HomePage/view/Screens/HomePage.dart';

class OtpVerificationPage extends StatefulWidget {
  static const String routeName = '/otp_verification';

  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    final code = otpController.text.trim();

    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter the OTP code")),
      );
      return;
    }

    // Get user_id from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User ID not found. Please sign up again.")),
      );
      return;
    }

    // Dispatch Bloc event for OTP verification
    context.read<AuthBloc>().add(VerifyOtpEvent(userId: userId, otp: code));
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1A2B4C); // الأزرق الغامق
    const accent = Color(0xFF4FD1C5); // التركوازي
    const background = Color(0xFFF7F9FA);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is OtpError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
            if (state is OtpSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Verification successful")),
              );
              // Navigate to home/dashboard after successful verification
              Navigator.pushReplacementNamed(context, HomePage.routeName);
            }
          },
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // Logo Header Circle
                  Container(
                    height: 95,
                    width: 95,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      "assets/AppLogo-removebg-preview.png",
                      color: primary,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Verify Your Account",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: primary,
                      fontFamily: "Cairo",
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Enter the OTP code sent to your email to complete registration.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontFamily: "Cairo",
                    ),
                  ),

                  const SizedBox(height: 40),

                  // OTP Field
                  _buildInput(
                    controller: otpController,
                    label: "OTP Code",
                    icon: Icons.verified_outlined,
                  ),
                  const SizedBox(height: 32),

                  // Verify Button
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      final loading = state is OtpLoading;

                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: loading ? null : _verifyOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: loading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                )
                              : const Text(
                                  "Verify",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Cairo",
                                  ),
                                ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "Back to Sign Up",
                      style: TextStyle(
                        color: primary,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Custom input builder
  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    const primary = Color(0xFF1A2B4C);

    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(fontFamily: "Cairo"),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: primary,
          fontFamily: "Cairo",
        ),
        prefixIcon: Icon(icon, color: primary),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary.withOpacity(.20)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary.withOpacity(.20)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primary, width: 1.3),
        ),
      ),
    );
  }
}
