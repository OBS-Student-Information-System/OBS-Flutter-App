import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/utils/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Updated Import
import '../data/repositories/auth_repository.dart';
import 'controllers/auth_controller.dart';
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
  Map<String, dynamic>? _viewState;
  Map<String, dynamic>? _initCookies;
  bool _isLoadingCaptcha = false;
  bool _isLoggingInLocal = false;
  String? _loginError;

  // Quick Login State
  bool _hashedCredentials = false; // Quick login mode
  String? _savedStudentNo;

  @override
  void initState() {
    super.initState();
    // Start loading initial data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCaptcha();
      _checkSavedCredentials();
    });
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

  Future<void> _checkSavedCredentials() async {
    try {
      final repo = await ref.read(authRepositoryProvider.future);
      final saved = await repo.getSavedCredentials();

      if (mounted && saved != null) {
        setState(() {
          _hashedCredentials = true;
          _savedStudentNo = saved['studentNo'];
        });
      }
    } catch (e) {
      // Ignore errors, stay in full login mode
    }
  }

  Future<void> _loadCaptcha() async {
    setState(() => _isLoadingCaptcha = true);

    // reset init data
    _viewState = null;
    _initCookies = null;
    _captchaBase64 = null;

    try {
      AppLogger.d(LogTag.auth, 'Loading Captcha...');
      final repo = await ref.read(authRepositoryProvider.future);
      // Wait a moment to ensure mounted is stable? (Should be fine in PostFrameCallback)
      final dynamic result = await repo.initLogin();
      AppLogger.d(LogTag.auth, 'InitLogin Result Type: ${result.runtimeType}');
      AppLogger.d(LogTag.auth,
          'InitLogin Result (preview): ${result.toString().substring(0, result.toString().length > 50 ? 50 : result.toString().length)}');
      AppLogger.d(LogTag.auth, 'Mounted: $mounted');

      if (mounted && result is Map) {
        // Safe extraction with debugging
        final captchaVal = result['captcha_image'];
        final viewStateVal = result['view_state'];
        final cookiesVal = result['cookies'];

        AppLogger.d(LogTag.auth, 'Captcha Type: ${captchaVal.runtimeType}');
        AppLogger.d(LogTag.auth, 'ViewState Type: ${viewStateVal.runtimeType}');

        setState(() {
          // Convert to String safely instead of casting
          _captchaBase64 = captchaVal?.toString();

          // Correctly handle ViewState as Map
          if (viewStateVal is Map) {
            _viewState = Map<String, dynamic>.from(viewStateVal);
            AppLogger.d(LogTag.auth,
                'ViewState Map set with keys: ${_viewState?.keys.toList()}');
          } else {
            AppLogger.e(LogTag.auth,
                'ViewState is NOT a Map! Type: ${viewStateVal.runtimeType}');
            // This is a critical error now as backend expects Map
            _viewState = null;
          }

          if (cookiesVal is Map) {
            _initCookies = Map<String, dynamic>.from(cookiesVal);
          } else {
            AppLogger.w(
                LogTag.auth, 'Cookies is not a map: ${cookiesVal.runtimeType}');
          }
          _isLoadingCaptcha = false;
        });
        AppLogger.d(LogTag.auth,
            'Captcha Set. Base64 length: ${_captchaBase64?.length}');
      } else {
        AppLogger.w(LogTag.auth,
            'Failed to update state. Mounted: $mounted, IsResultMap: ${result is Map}');
        if (mounted) {
          setState(() => _isLoadingCaptcha = false);
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.captchaFormatError)),
          );
        }
      }
    } catch (e, st) {
      AppLogger.e(LogTag.auth, 'Load Captcha Error', error: e, stackTrace: st);
      if (mounted) {
        setState(() => _isLoadingCaptcha = false);
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.captchaLoadError(e.toString()))),
        );
      }
    }
  }

  Future<void> _handleLogin() async {
    if (_viewState == null || _initCookies == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.captchaWaitMessage)),
      );
      return;
    }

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

    setState(() {
      _isLoggingInLocal = true;
      _loginError = null;
    });

    try {
      // Call Controller
      await ref.read(authControllerProvider.notifier).login(
            username,
            password,
            _captchaController.text,
            _viewState!,
            _initCookies!,
          );
    } catch (e) {
      if (mounted) {
        setState(() {
          _loginError = e.toString();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoggingInLocal = false;
        });
      }
    }
  }

  void _switchToFullLogin() {
    setState(() => _hashedCredentials = false);
  }

  @override
  Widget build(BuildContext context) {
    // Screen size for responsive layout
    final colorScheme = Theme.of(context).colorScheme;

    final isLoading = _isLoggingInLocal;
    final credentialError = _loginError;
    const String? captchaError = null; // Can be improved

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
                isLoading,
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
  Widget _buildLoginCard(ColorScheme colorScheme, String? credentialError,
      String? captchaError, bool isLoading) {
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
                  isLoggingIn: isLoading,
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
                  isLoggingIn: isLoading,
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
