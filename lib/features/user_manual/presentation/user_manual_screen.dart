import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/widgets/module_guard.dart';
import '../data/user_manual_repository.dart';

class UserManualScreen extends ConsumerStatefulWidget {
  const UserManualScreen({super.key});

  @override
  ConsumerState<UserManualScreen> createState() => _UserManualScreenState();
}

class _UserManualScreenState extends ConsumerState<UserManualScreen> {
  Uint8List? _pdfBytes;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadManual();
  }

  Future<void> _loadManual() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final repo = await ref.read(userManualRepositoryProvider.future);
      final manual = await repo.getUserManual();

      if (manual != null && mounted) {
        setState(() {
          _pdfBytes = base64Decode(manual.pdfBase64);
          _isLoading = false;
        });
      } else {
        if (mounted) {
          final l10n = AppLocalizations.of(context)!;
          setState(() {
            _errorMessage = l10n.userManualNotFound;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _errorMessage = l10n.errorWithDetail(e.toString());
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _refreshManual() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final repo = await ref.read(userManualRepositoryProvider.future);
      final manual = await repo.refreshUserManual();

      if (manual != null && mounted) {
        setState(() {
          _pdfBytes = base64Decode(manual.pdfBase64);
          _isLoading = false;
        });
      } else {
        if (mounted) {
          final l10n = AppLocalizations.of(context)!;
          setState(() {
            _errorMessage = l10n.userManualRefreshFailed;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _errorMessage = l10n.errorWithDetail(e.toString());
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ModuleGuard(
      moduleKey: 'user_manual',
      child: Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.userManualTitle),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        elevation: 0,
        actions: [
          if (!_isLoading)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _refreshManual,
              tooltip: l10n.refreshTooltip,
            ),
        ],
      ),
      body: _buildBody(theme, l10n),
    ));
  }

  Widget _buildBody(ThemeData theme, AppLocalizations l10n) {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(l10n.userManualLoading),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadManual,
              child: Text(l10n.retryButton),
            ),
          ],
        ),
      );
    }

    if (_pdfBytes == null) {
      return Center(
        child: Text(l10n.userManualNotFound),
      );
    }

    return PdfPreview(
      build: (_) => _pdfBytes!,
      canChangeOrientation: false,
      canChangePageFormat: false,
      canDebug: false,
      allowSharing: false,
      allowPrinting: false,
      pdfFileName: 'kullanim_kilavuzu.pdf',
    );
  }
}
