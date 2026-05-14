import 'package:flutter/material.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _isPasswordVissible = false;

  //color
  final Color _primaryColor = const Color(0xFF4F46E5);
  final Color _darkTextColor = const Color(0xFF0F172A);
  final Color _bodyTextColor = const Color(0xFF475569);
  final Color _borderColor = const Color(0xFFE3E8F0);
  final Color _bgLight = const Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Stack(
        children: [
          _BackgroundDecoration(color: _primaryColor),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        _loginHeader(
                          darkColor: _darkTextColor,
                          bodyColor: _bodyTextColor,
                        ),
                        const SizedBox(height: 40),
                        _LoginFormFields(
                          primaryColor: _primaryColor,
                          bodyColor: _bodyTextColor,
                          borderColor: _borderColor,
                          darkColor: _darkTextColor,
                          isPasswordVissible: _isPasswordVissible,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//widget box shape circle
class _BackgroundDecoration extends StatelessWidget {
  final Color color;
  const _BackgroundDecoration({required this.color});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -60,
          child: _blob(200, color.withOpacity(0.08)),
        ),
        Positioned(
          bottom: -80,
          right: -60,
          child: _blob(230, color.withOpacity(0.08)),
        ),
      ],
    );
  }

  Widget _blob(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

//login header
class _loginHeader extends StatelessWidget {
  final Color darkColor, bodyColor;

  const _loginHeader({required this.darkColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 70),
        Text(
          "Welcome back",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: darkColor,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          "Enter your credentials to access your account",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: bodyColor,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _LoginFormFields extends StatelessWidget {
  final Color primaryColor, bodyColor, borderColor, darkColor;
  final bool isPasswordVissible;

  const _LoginFormFields({
    required this.primaryColor,
    required this.bodyColor,
    required this.borderColor,
    required this.darkColor,
    required this.isPasswordVissible,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label("Email Address"),
        _inputField(Icons.mail_outline_rounded, "Enter your Email"),
      ],
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsetsGeometry.only(bottom: 10, left: 4),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: bodyColor.withOpacity(0.8),
        letterSpacing: 1.2,
      ),
    ),
  );

  Widget _inputField(
    IconData icon,
    String hint, {
    bool isPassword = false,
    Widget? suffix,
  }) {
    return Container(
      child: TextField(
        obscureText: isPassword && !isPasswordVissible,
        style: TextStyle(color: darkColor),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: const Offset(0,4)
          )
        ]
        )
      );
  }
}
