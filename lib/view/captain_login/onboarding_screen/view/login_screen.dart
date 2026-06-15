import 'package:delivery_partner/helper.dart/onboarding_banner.dart';
import 'package:delivery_partner/helper.dart/role_selection.dart';
import 'package:delivery_partner/view/agent_login/registration/view/agent_registration.dart';import 'package:delivery_partner/view/captain_login/registration/view/captain_registration.dart';
import 'package:delivery_partner/view/captain_login/onboarding_screen/view/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  final bool isAgent;
  const LoginScreen({
    super.key,
    this.isAgent = false,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isEmailMode = false;
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool canPop = Navigator.of(context).canPop();
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const RoleSelectionScreen(),
          ),
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xffE1424F),
        body: Stack(
        children: [
          // Main Scrollable Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Top Reusable Banner
                  const OnboardingBanner(height: 300),
                  const SizedBox(height: 20),

                  // Semi-transparent Content Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18.0,
                        vertical: 32.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: 0.15,
                        ), // Frost Glass Overlay
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 1.5,
                        ),
                      ),
                      child: _buildLoginEntryLayout(),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Bottom Option Action
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 14,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => widget.isAgent
                                  ? const AgentRegistrationScreen()
                                  : const CaptainRegistrationScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Register",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Back Navigation Arrow button (Overlay)
          Positioned(
            top: 80,
            left: 20,
            child: CircleAvatar(
              backgroundColor: const Color(0xffD71E32),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  } else {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const RoleSelectionScreen(),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }

  // 1. Initial Login Layout (Phone / Email Tab select and entry)
  Widget _buildLoginEntryLayout() {
    return Column(
      key: const ValueKey('login_entry'),
      children: [
        Text(
          "Login",
          style: GoogleFonts.radioCanada(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 25),

        // Custom Tab Selectors (Phone | Email)
        Container(
          height: 45,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _isEmailMode = false;
                    _inputController.clear();
                  }),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: !_isEmailMode
                          ? const Color(0xffE53950)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      "Phone",
                      style: TextStyle(
                        color: !_isEmailMode
                            ? Colors.white
                            : const Color(0xffE53950),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _isEmailMode = true;
                    _inputController.clear();
                  }),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _isEmailMode
                          ? const Color(0xffE53950)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      "Email",
                      style: TextStyle(
                        color: _isEmailMode
                            ? Colors.white
                            : const Color(0xffE53950),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Label Text
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            _isEmailMode ? "Enter Email Address " : "Enter Phone Number ",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Text Field Input
        TextField(
          controller: _inputController,
          keyboardType: _isEmailMode
              ? TextInputType.emailAddress
              : TextInputType.phone,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            hintText: _isEmailMode
                ? "Enter a valid email address"
                : "Enter a valid phone number",
            hintStyle: const TextStyle(color: Colors.black38),
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Action Button: Send OTP
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              if (_inputController.text.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OtpScreen(
                      isEmailMode: _isEmailMode,
                      inputValue: _inputController.text,
                      isAgent: widget.isAgent,
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffE53950),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Send OTP",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
