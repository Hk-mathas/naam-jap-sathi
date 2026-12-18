import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naam_jap_sathi/core/services/firebase_service.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';

class OtpVerifyScreen extends StatefulWidget {
  final String phoneNumber;
  final String verificationId;
  final int resendToken;

  const OtpVerifyScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
    required this.resendToken,
  });

  @override
  ConsumerState<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends ConsumerState<OtpVerifyScreen> {
  final TextEditingController _otpController = TextEditingController();
  final FirebaseService _firebase = FirebaseService();
  bool _isLoading = false;

  void _verifyOtp() async {
    final otp = _otpController.text.trim();
    if (otp.length != 6) return;

    try {
      setState(() => _isLoading = true);
      await _firebase.signInWithCredential(
        await _firebase.verifyOtp(
          verificationId: widget.verificationId,
          smsCode: otp,
          codeAutoRetrievalTimeout: () {},
        ),
      );
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid OTP')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.enterOtp),
        backgroundColor: AppConstants.saffron,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _otpController,
              decoration: InputDecoration(
                labelText: localizations.enterOtp,
                hintText: localizations.otpHint,
                keyboardType: TextInputType.number,
              ),
              maxLength: 6,
              maxLengthEnforced: false,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _verifyOtp,
              child: Text(localizations.verifyOtp),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                // In a real app, this would call the resendToken
                // For now, we'll just show a message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Resend OTP')),
                );
              },
              child: Text(localizations.resendOtp),
            ),
          ],
        ),
      ),
    );
  }
}