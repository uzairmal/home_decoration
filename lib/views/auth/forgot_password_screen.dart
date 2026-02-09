import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/auth_viewmodel.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Text('Forgot Your Password? ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Text('🔑', style: TextStyle(fontSize: 28)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter the email associated with your Decorify account below. We\'ll send you an OTP code to reset your password.',
                  style: TextStyle(fontSize: 16, color: Color(0xFF9E9E9E)),
                ),
                const SizedBox(height: 32),
                const Text('Your Registered Email', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'andrew.ainsley@yourdomain.com',
                    prefixIcon: const Icon(Icons.email_outlined, size: 20),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Email is required';
                    if (!value.contains('@')) return 'Invalid email address';
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: vm.isLoading
                        ? null
                        : () {
                      if (_formKey.currentState!.validate()) {
                        // Use named parameter as defined in AuthViewModel
                        vm.sendOTP(
                          context,
                          email: _emailController.text,
                        );
                      }
                    },
                    child: vm.isLoading
                        ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                        : const Text('Send OTP Code'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}