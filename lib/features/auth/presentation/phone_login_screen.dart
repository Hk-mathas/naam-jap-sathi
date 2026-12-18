import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naam_jap_sathi/core/services/firebase_service.dart';
import 'package:naam_jap_sathi/core/services/data_repositories.dart';
import 'package:naam_jap_sathi/features/auth/presentation/otp_verify_screen.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';

class PhoneLoginScreen extends ConsumerStatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  ConsumerState<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends ConsumerState<PhoneLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final JapEntriesRepository _repo = JapEntriesRepository();
  final FirebaseService _firebase = FirebaseService();
  bool _isLoading = false;
  bool _isPhoneAllowed = true;

  @override
  void initState() {
    super.initState();
    _checkPhoneAllowed();
  }

  Future<void> _checkPhoneAllowed() async {
    try {
      final allowed = await _repo.isPhoneAllowed(_phoneController.text.trim());
      if (!allowed) {
        setState(() => _isPhoneAllowed = false);
      }
    } catch (e) {
      setState(() => _isPhoneAllowed = false);
    }
  }

  void _sendOtp() {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty || phone.length != 10) {
      return;
    }
    _sendOtpToFirebase(phone);
  }

  void _sendOtpToFirebase(String phone) async {
    setState(() => _isLoading = true);
    try {
      await _firebase.verifyPhoneNumber(
        phoneNumber: phone,
        verificationCompleted: (credential) async {
          // Sign in automatically
          await _firebase.signInWithCredential(credential);
          if (mounted) {
            Navigator.pushReplacementNamed(context, AppConstants.routeHome);
          }
        },
        verificationFailed: (code, message) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message)),
          );
        },
        codeSent: (verificationId, smsCode, resendToken) {
          setState(() => _isLoading = false);
          // Navigate to OTP screen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OtpVerifyScreen(
              phoneNumber: phone,
              verificationId: verificationId,
              resendToken: resendToken,
            )),
          );
        },
        codeAutoRetrievalTimeout: (verificationId) {},
      );
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appName),
        backgroundColor: AppConstants.saffron,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: localizations.enterPhone,
                hintText: localizations.phoneHint,
                prefixIcon: const Icon(Icons.phone),
                keyboardType: TextInputType.phone,
              ),
              maxLength: 10,
            ),
            const SizedBox(height: 24),
            if (!_isPhoneAllowed)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  localizations.phoneNotAllowed,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ElevatedButton(
              onPressed: _isLoading ? null : _sendOtp,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : Text(localizations.sendOtp),
            ),
          ],
        ),
      ),
    );
  }
}