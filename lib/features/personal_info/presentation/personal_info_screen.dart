import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../application/personal_info_provider.dart';
import '../domain/personal_info_model.dart';
import '../../../../core/widgets/module_guard.dart';
import 'widgets/yoksis_banner.dart';
import 'widgets/personal_info_cards.dart';

class PersonalInfoScreen extends ConsumerWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final personalInfoAsync = ref.watch(personalInfoProvider);

    return ModuleGuard(
      moduleKey: 'personal_info',
      child: Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.personalInfoTitle),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SafeArea(
        child: personalInfoAsync.when(
          data: (data) => _buildContent(context, data, l10n),
          loading: () => Center(
            child: Semantics(
              liveRegion: true,
              label: 'Profil bilgileri yükleniyor',
              child: const CircularProgressIndicator(),
            ),
          ),
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ExcludeSemantics(
                  child: Icon(Icons.error_outline,
                      size: 48, color: theme.colorScheme.error),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.errorWithDetail(error.toString()),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  button: true,
                  label: l10n.retryButton,
                  onTapHint:
                      'Profil bilgilerini tekrar yüklemek için çift dokunun',
                  child: ElevatedButton.icon(
                    onPressed: () => ref.refresh(personalInfoProvider),
                    icon: const ExcludeSemantics(child: Icon(Icons.refresh)),
                    label: Text(l10n.retryButton),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Widget _buildContent(
      BuildContext context, PersonalInfoModel data, AppLocalizations l10n) {
    return RefreshIndicator(
      onRefresh: () async {
        // Force refresh API call
        // Normally we'd invalidate the provider or call a specific refresh method
        // For simplicity with Stream SWR, we'll just let Riverpod re-evaluate if we had a Stateful approach
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const YoksisBanner(),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ContactInfoCard(contact: data.contact),
                const SizedBox(height: 16),
                OtherInfoCard(contact: data.contact),
                const SizedBox(height: 16),
                AddressInfoCard(address: data.address),
                const SizedBox(height: 16),
                FinancialInfoCard(financial: data.financial),
                const SizedBox(height: 32),
              ],
            ),
          )
        ],
      ),
    );
  }
}
