import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_app/l10n/app_localizations.dart';

class PrivacyPolicyScreen extends ConsumerWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.privacyPolicy),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: const Text(_policyText),
      ),
    );
  }
}

const String _policyText = '''Rigel Voyager values your privacy. We only store the information necessary for you to access the application, such as your username and password. This data is kept securely and is not shared with third parties.

We may collect anonymous usage statistics to improve the experience of the app. No personal information is associated with this data.

You can request the deletion of your account at any time and your personal information will be permanently removed from our systems.

For any questions about this policy or about your personal data, please contact Lincon Venicios Gallod dos Santos at lincongallo@gmail.com.''';
