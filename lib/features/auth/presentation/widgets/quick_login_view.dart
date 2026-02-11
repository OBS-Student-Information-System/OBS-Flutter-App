import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'smart_captcha_row.dart';

class QuickLoginView extends StatelessWidget {
  final String savedStudentNo;
  final TextEditingController captchaController;
  final FocusNode captchaFocusNode;
  final String? captchaBase64;
  final bool isLoadingCaptcha;
  final bool isLoggingIn;
  final String? captchaError;
  final VoidCallback onRefreshCaptcha;
  final VoidCallback onLogin;
  final VoidCallback onSwitchUser;

  const QuickLoginView({
    super.key,
    required this.savedStudentNo,
    required this.captchaController,
    required this.captchaFocusNode,
    required this.captchaBase64,
    required this.isLoadingCaptcha,
    required this.isLoggingIn,
    required this.onRefreshCaptcha,
    required this.onLogin,
    required this.onSwitchUser,
    this.captchaError,
  });

  String _maskStudentNo(String no) {
    if (no.length < 6) return no;
    return '${no.substring(0, 3)}******${no.substring(no.length - 3)}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Masked Student Number Display
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border:
                Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Icon(Icons.person, color: colorScheme.primary, size: 28),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.quickLoginTitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _maskStudentNo(savedStudentNo),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Captcha Section
        SmartCaptchaRow(
          controller: captchaController,
          focusNode: captchaFocusNode,
          captchaBase64: captchaBase64,
          isLoading: isLoadingCaptcha,
          errorText: captchaError,
          onRefresh: onRefreshCaptcha,
          onSubmitted: onLogin,
        ),
        const SizedBox(height: 20),

        // Quick Login Button
        SizedBox(
          height: 50,
          child: FilledButton(
            onPressed: isLoggingIn ? null : onLogin,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: isLoggingIn
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : Text(l10n.loginButton, style: const TextStyle(fontSize: 16)),
          ),
        ),
        const SizedBox(height: 16),

        // Switch User Button
        OutlinedButton.icon(
          onPressed: onSwitchUser,
          icon: const Icon(Icons.swap_horiz),
          label: Text(l10n.switchUserButton),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}
