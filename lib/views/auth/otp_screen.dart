import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/otp_viewmodel.dart';

class OTPVerificationScreen extends StatelessWidget {
  const OTPVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OTPViewModel>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Text('Enter OTP Code ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  Text('🔐', style: TextStyle(fontSize: 28)),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Check your email inbox for a message from Decorify. Enter the one-time verification code below to proceed with resetting your password.',
                style: TextStyle(fontSize: 16, color: Color(0xFF9E9E9E)),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  3,
                      (index) => Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: vm.otp[index].isNotEmpty ? const Color(0xFFC49A6C) : const Color(0xFFE0E0E0),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: vm.controllers[index],
                      focusNode: vm.focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      decoration: const InputDecoration(border: InputBorder.none, counterText: ''),
                      onChanged: (value) => vm.updateOTP(index, value, context),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text('You can resend the code in ${vm.resendTimer} seconds',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF9E9E9E))),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: vm.resendTimer == 0 ? () => vm.resendOTP() : null,
                  child: Text(
                    'Resend code',
                    style: TextStyle(
                      color: vm.resendTimer == 0 ? const Color(0xFFC49A6C) : const Color(0xFFBDBDBD),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              if (vm.isLoading) const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
