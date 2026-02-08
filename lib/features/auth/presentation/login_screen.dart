import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/tenant_config_provider.dart';
import '../data/auth_repository.dart';
import 'auth_controller.dart';
import '../domain/auth_state.dart';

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
  bool _obscurePassword = true;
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

  String _maskStudentNo(String no) {
    if (no.length < 6) return no;
    return '${no.substring(0, 3)}******${no.substring(no.length - 3)}';
  }

  @override
  Widget build(BuildContext context) {
    // Screen size for responsive layout
    final screenSize = MediaQuery.of(context).size;
    final colorScheme = Theme.of(context).colorScheme;

    // Watch auth state for errors
    final authState = ref.watch(authControllerProvider);
    final credentialError = authState.errorMessage; // Simplify handling
    final captchaError = null; // Can be improved

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Header Area
              _buildHeader(colorScheme, screenSize),
              const SizedBox(height: 32),

              // Login Form Card
              _buildLoginCard(
                  colorScheme, _isLoggingIn, credentialError, captchaError),

              const SizedBox(height: 48),

              // Footer
              Text(
                '© 2026 OBS Mobile',
                style: TextStyle(color: colorScheme.outline),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ColorScheme colorScheme, Size screenSize) {
    final tenantConfigAsync = ref.watch(tenantConfigProvider);
    final maxLogoHeight = screenSize.height * 0.30; // 30% of screen height

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      alignment: Alignment.center,
      child: tenantConfigAsync.when(
        data: (config) {
          // Try horizontal logo first, fallback to square
          final logoPath =
              config.branding.logoHorizontal ?? config.branding.logoSquare;

          if (logoPath != null) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: maxLogoHeight,
                maxWidth: screenSize.width * 0.8, // Increased to 80% width
              ),
              child: Image.asset(
                logoPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to icon if logo fails to load
                  return Icon(
                    Icons.school,
                    size: 80,
                    color: colorScheme.primary,
                  );
                },
              ),
            );
          }

          // No logo configured, use default icon
          return Icon(
            Icons.school,
            size: 80,
            color: colorScheme.primary,
          );
        },
        loading: () => Icon(
          Icons.school,
          size: 80,
          color: colorScheme.primary,
        ),
        error: (_, __) => Icon(
          Icons.school,
          size: 80,
          color: colorScheme.primary,
        ),
      ),
    );
  }

  /// Form Card: White container with inputs (max 500px width)
  Widget _buildLoginCard(ColorScheme colorScheme, bool isSubmitting,
      String? credentialError, String? captchaError) {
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Conditional: Quick Login or Full Login
                if (_hashedCredentials) ...[
                  _buildQuickLoginContent(colorScheme, captchaError),
                ] else ...[
                  // Student Number Input
                  _buildStudentNumberField(colorScheme, credentialError),
                  const SizedBox(height: 16),

                  // Password Input
                  _buildPasswordField(colorScheme),
                  const SizedBox(height: 16),

                  // Smart Captcha Row
                  _buildSmartCaptchaRow(colorScheme, captchaError),
                ],

                const SizedBox(height: 24),

                // Login Button for Full Login (Quick Login has its own button)
                if (!_hashedCredentials)
                  SizedBox(
                    height: 50,
                    child: FilledButton(
                      onPressed: isSubmitting ? null : _handleLogin,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isSubmitting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white),
                            )
                          : const Text('Giriş Yap',
                              style: TextStyle(fontSize: 16)),
                    ),
                  ),
              ],
            ),
          ),
        ));
  }

  /// Quick Login Content (masked student no + captcha + switch button)
  Widget _buildQuickLoginContent(
      ColorScheme colorScheme, String? captchaError) {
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
                      'Öğrenci No',
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _maskStudentNo(_savedStudentNo!),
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

        // Captcha Section (reuse existing captcha row)
        _buildSmartCaptchaRow(colorScheme, captchaError),
        const SizedBox(height: 20),

        // Quick Login Button
        SizedBox(
          height: 50,
          child: FilledButton(
            onPressed: _isLoggingIn ? null : _handleLogin,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _isLoggingIn
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Giriş Yap', style: TextStyle(fontSize: 16)),
          ),
        ),
        const SizedBox(height: 16),

        // Switch User Button
        OutlinedButton.icon(
          onPressed: _switchToFullLogin,
          icon: const Icon(Icons.swap_horiz),
          label: const Text('Başka Kullanıcı'),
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

  /// Student Number Field (with User icon, numeric keyboard)
  Widget _buildStudentNumberField(
      ColorScheme colorScheme, String? credentialError) {
    return TextField(
      controller: _userController,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      onSubmitted: (_) => _passFocusNode.requestFocus(),
      decoration: InputDecoration(
        labelText: 'Öğrenci No',
        hintText: '123456789',
        prefixIcon: Icon(Icons.person_outline, color: colorScheme.primary),
        errorText: credentialError, // Show credential errors here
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
    );
  }

  /// Password Field (with Lock icon, Eye toggle)
  Widget _buildPasswordField(ColorScheme colorScheme) {
    return TextField(
      controller: _passController,
      obscureText: _obscurePassword,
      focusNode: _passFocusNode,
      textInputAction: TextInputAction.next,
      onSubmitted: (_) => _captchaFocusNode.requestFocus(),
      decoration: InputDecoration(
        labelText: 'Şifre',
        hintText: '••••••',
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
    );
  }

  /// Smart Captcha Row: Input + Image + Refresh
  Widget _buildSmartCaptchaRow(ColorScheme colorScheme, String? captchaError) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Captcha Input (Expanded)
        Expanded(
          flex: 4, // 40% width
          child: TextField(
            controller: _captchaController,
            focusNode: _captchaFocusNode,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _handleLogin(),
            decoration: InputDecoration(
              labelText: 'Güvenlik Kodu',
              hintText: 'ABCD',
              errorText: captchaError,
              prefixIcon: Icon(Icons.security, color: colorScheme.primary),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.primary, width: 2),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Captcha Image Container (Fixed Width)
        Expanded(
          flex: 3, // 30% width
          child: Container(
            height: 56, // Match default input height
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _loadCaptcha,
                borderRadius: BorderRadius.circular(12),
                child: _isLoadingCaptcha
                    ? const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : _captchaBase64 != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              base64Decode(_captchaBase64!),
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.broken_image,
                                      size: 20, color: Colors.grey),
                                );
                              },
                            ),
                          )
                        : const Center(
                            child: Icon(Icons.refresh, color: Colors.grey),
                          ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
