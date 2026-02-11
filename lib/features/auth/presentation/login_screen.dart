import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart';
import 'auth_controller.dart';
import 'widgets/login_header.dart';
import 'widgets/login_form.dart';
import 'widgets/quick_login_view.dart';
import 'widgets/language_selector.dart';
import 'widgets/theme_selector.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  // Controllers
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _captchaController = TextEditingController();
  final _passFocusNode = FocusNode();
  final _captchaFocusNode = FocusNode();

  // State
  String? _captchaBase64;
  bool _isLoadingCaptcha = false;
  bool _isLoggingIn = false; // Local loading state for button

  // Quick Login State
  bool _hashedCredentials = false; // Quick login mode
  String? _savedStudentNo;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkSavedCredentials();
    });
  }

  Future<void> _checkSavedCredentials() async {
    final repo = await ref.read(authRepositoryProvider.future);
    final saved = await repo.getSavedCredentials();

    if (saved != null && mounted) {
      setState(() {
        _hashedCredentials = true;
        _savedStudentNo = saved['studentNo'];
      });
    }

    // Load captcha regardless of saved credentials
    await _loadCaptcha();
  }

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    _captchaController.dispose();
    _passFocusNode.dispose();
    _captchaFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadCaptcha() async {
    setState(() => _isLoadingCaptcha = true);

    final repo = await ref.read(authRepositoryProvider.future);
    final image = await repo.initLogin();

    if (mounted) {
      setState(() {
        _captchaBase64 = image;
        _isLoadingCaptcha = false;
      });
    }
  }

  Future<void> _handleLogin() async {
    setState(() => _isLoggingIn = true);

    // Get credentials based on mode
    String username, password;

    if (_hashedCredentials) {
      // Quick login: use saved credentials
      final repo = await ref.read(authRepositoryProvider.future);
      final saved = await repo.getSavedCredentials();

      if (saved == null) {
        // Credentials lost somehow, switch to full login
        setState(() {
          _hashedCredentials = false;
          _isLoggingIn = false;
        });
        return;
      }

      username = saved['studentNo']!;
      password = saved['password']!;
    } else {
      // Full login: use form inputs
      username = _userController.text;
      password = _passController.text;
    }

    await ref.read(authControllerProvider.notifier).login(
          username,
          password,
          _captchaController.text,
        );

    // Reset loading after login completes (success or failure)
    if (mounted) setState(() => _isLoggingIn = false);
  }

  void _switchToFullLogin() {
    setState(() => _hashedCredentials = false);
  }

  @override
  Widget build(BuildContext context) {
    // Screen size for responsive layout
    final colorScheme = Theme.of(context).colorScheme;

    // Watch auth state for errors
    final authState = ref.watch(authControllerProvider);
    final credentialError = authState.errorMessage; // Simplify handling
    const captchaError = null; // Can be improved

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Header Area
              const Align(
                alignment: Alignment.topRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ThemeSelector(),
                    SizedBox(width: 8),
                    LanguageSelector(),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const LoginHeader(),
              const SizedBox(height: 32),

              // Login Form Card
              _buildLoginCard(
                colorScheme,
                credentialError,
                captchaError,
              ),

              const SizedBox(height: 48),

              // Footer
              Text(
                AppLocalizations.of(context)!.footerCopyright,
                style: TextStyle(color: colorScheme.outline),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Form Card: White container with inputs (max 500px width)
  Widget _buildLoginCard(
      ColorScheme colorScheme, String? credentialError, String? captchaError) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 500, // Max width for better desktop/tablet view
      ),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _hashedCredentials
              ? QuickLoginView(
                  savedStudentNo: _savedStudentNo!,
                  captchaController: _captchaController,
                  captchaFocusNode: _captchaFocusNode,
                  captchaBase64: _captchaBase64,
                  isLoadingCaptcha: _isLoadingCaptcha,
                  isLoggingIn: _isLoggingIn,
                  captchaError: captchaError,
                  onRefreshCaptcha: _loadCaptcha,
                  onLogin: _handleLogin,
                  onSwitchUser: _switchToFullLogin,
                )
              : LoginForm(
                  userController: _userController,
                  passController: _passController,
                  captchaController: _captchaController,
                  passFocusNode: _passFocusNode,
                  captchaFocusNode: _captchaFocusNode,
                  captchaBase64: _captchaBase64,
                  isLoadingCaptcha: _isLoadingCaptcha,
                  isLoggingIn: _isLoggingIn,
                  credentialError: credentialError,
                  captchaError: captchaError,
                  onRefreshCaptcha: _loadCaptcha,
                  onLogin: _handleLogin,
                ),
        ),
      ),
    );
  }
}
