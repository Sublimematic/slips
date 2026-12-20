import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _agreed = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return;

    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Terms aur Privacy Policy accept karein')),
      );
      return;
    }

    // BETA: fake signup. Baad mein yahan Firebase aayega.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account ban gaya! Ab login karein.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create account',
      subtitle: 'A few details to get started',
      showBack: true,
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Already have an account?', style: TextStyle(fontSize: 12)),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Log in', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              label: 'Full name',
              hint: 'Your name',
              icon: Icons.person_outline,
              controller: _nameController,
              validator: (v) => Validators.required(v, 'Name'),
            ),
            const SizedBox(height: 14),
            CustomTextField(
              label: 'Phone number',
              hint: '03XX XXXXXXX',
              icon: Icons.phone_outlined,
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              validator: Validators.phone,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              label: 'Email',
              hint: 'you@example.com',
              icon: Icons.email_outlined,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              label: 'Password',
              hint: 'At least 6 characters',
              icon: Icons.lock_outline,
              controller: _passwordController,
              isPassword: true,
              validator: Validators.password,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              label: 'Confirm password',
              hint: 'Type it again',
              icon: Icons.lock_outline,
              controller: _confirmController,
              isPassword: true,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Password dobara likhein';
                if (v != _passwordController.text) return 'Passwords match nahi karte';
                return null;
              },
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: _agreed,
                  onChanged: (v) => setState(() => _agreed = v ?? false),
                ),
                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'I agree to the Terms and Privacy Policy',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _signUp, child: const Text('Sign up')),
          ],
        ),
      ),
    );
  }
}