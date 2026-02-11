import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'smart_captcha_row.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController userController;
  final TextEditingController passController;
  final TextEditingController captchaController;
  final FocusNode passFocusNode;
  final FocusNode captchaFocusNode;
  final String? captchaBase64;
  final bool isLoadingCaptcha;
  final bool isLoggingIn;
  final String? credentialError;
  final String? captchaError;
  final VoidCallback onRefreshCaptcha;
  final VoidCallback onLogin;

  const LoginForm({
    super.key,
    required this.userController,
    required this.passController,
    required this.captchaController,
    required this.passFocusNode,
    required this.captchaFocusNode,
    required this.captchaBase64,
    required this.isLoadingCaptcha,
    required this.isLoggingIn,
    required this.onRefreshCaptcha,
    required this.onLogin,
    this.credentialError,
    this.captchaError,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Student Number Input
        TextField(
          controller: widget.userController,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => widget.passFocusNode.requestFocus(),
          decoration: InputDecoration(
            labelText: l10n.usernameLabel,
            hintText: l10n.usernameHint,
            prefixIcon: Icon(Icons.person_outline, color: colorScheme.primary),
            errorText: widget.credentialError != null &&
                    (widget.credentialError!.contains('Giriş başarısız') ||
                        widget.credentialError!.contains('Login failed'))
                ? l10n.invalidCredentials
                : widget.credentialError,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colorScheme.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Password Input
        TextField(
          controller: widget.passController,
          obscureText: _obscurePassword,
          focusNode: widget.passFocusNode,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => widget.captchaFocusNode.requestFocus(),
          decoration: InputDecoration(
            labelText: l10n.passwordLabel,
            hintText: l10n.passwordHint,
            prefixIcon: Icon(Icons.lock_outline, color: colorScheme.primary),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: colorScheme.onSurfaceVariant,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colorScheme.primary, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Smart Captcha Row
        SmartCaptchaRow(
          controller: widget.captchaController,
          focusNode: widget.captchaFocusNode,
          captchaBase64: widget.captchaBase64,
          isLoading: widget.isLoadingCaptcha,
          errorText: widget.captchaError,
          onRefresh: widget.onRefreshCaptcha,
          onSubmitted: widget.onLogin,
        ),

        const SizedBox(height: 24),

        // Login Button
        SizedBox(
          height: 50,
          child: FilledButton(
            onPressed: widget.isLoggingIn ? null : widget.onLogin,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: widget.isLoggingIn
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : Text(l10n.loginButton, style: const TextStyle(fontSize: 16)),
          ),
        ),
      ],
    );
  }
}
