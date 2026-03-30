// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_app/l10n/app_localizations.dart';
import '../providers.dart';
import 'register_screen.dart';
import 'home_screen.dart';
import 'privacy_policy_screen.dart';
import '../widgets/star_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: null,
      body: Stack(
        children: [
          const Positioned.fill(child: StarField()),
          Center(
            child: SingleChildScrollView(
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: isLargeScreen ? 400 : double.infinity,
                ),
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.public,
                        size: 64,
                        color: const Color(0xFF6EC6FF),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Rigel Voyager',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                      ),
                      const SizedBox(height: 32),
                      TextFormField(
                        controller: _usernameController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.username,
                          labelStyle: const TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Colors.white10,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: const Icon(Icons.person, color: Colors.white54),
                        ),
                        validator: (v) => v == null || v.isEmpty ? AppLocalizations.of(context)!.username : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.password,
                          labelStyle: const TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Colors.white10,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: const Icon(Icons.lock, color: Colors.white54),
                        ),
                        obscureText: true,
                        validator: (v) => v == null || v.length < 6 ? 'Min 6 chars' : null,
                      ),
                      const SizedBox(height: 16),
                      CheckboxListTile(
                        value: _rememberMe,
                        onChanged: (v) => setState(() => _rememberMe = v ?? false),
                        title: Text('Lembrar-me'),
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: const Color(0xFF6EC6FF),
                      ),
                      const SizedBox(height: 28),
                      _loading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.login, color: Color(0xFF6EC6FF)),
                                label: Text(
                                  AppLocalizations.of(context)!.login,
                                  style: const TextStyle(fontSize: 18, color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2196F3),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 8,
                                  shadowColor: const Color(0xFF6EC6FF).withOpacity(
                                    0.5,
                                  ),
                                ),
                                onPressed: () async {
                                  if (!_formKey.currentState!.validate()) return;
                                    setState(() => _loading = true);
                                    final success = await ref
                                      .read(authServiceProvider)
                                      .login(
                                        _usernameController.text,
                                        _passwordController.text,
                                        _rememberMe,
                                      );
                                    setState(() => _loading = false);
                                    if (success) {
                                      Navigator.of(context)
                                        .pushAndRemoveUntil(
                                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                                          (_) => false,
                                        );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(AppLocalizations.of(context)!.loginFailed)),
                                      );
                                    }
                                },
                              ),
                            ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const RegisterScreen()),
                          );
                        },
                        child: Text(
                          AppLocalizations.of(context)!.createAccount,
                          style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
                          );
                        },
                        child: Text(
                          AppLocalizations.of(context)!.privacyPolicy,
                          style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
