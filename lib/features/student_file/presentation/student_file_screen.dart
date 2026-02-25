import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../domain/models/student_file_model.dart';
import '../presentation/controllers/student_file_controller.dart';
import 'student_file_detail_screen.dart';

class StudentFileScreen extends ConsumerWidget {
  const StudentFileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final studentFileAsync = ref.watch(studentFileControllerProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.studentFileTitle),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SafeArea(
        child: studentFileAsync.when(
          data: (data) {
            if (data == null) {
              return Center(child: Text(l10n.studentFileNotFound));
            }
            return _buildContent(context, ref, data, l10n, theme);
          },
          loading: () => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(l10n.studentFileLoading),
              ],
            ),
          ),
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline,
                    size: 48, color: theme.colorScheme.error),
                const SizedBox(height: 16),
                Text(
                  l10n.errorWithDetail(error.toString()),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => ref
                      .read(studentFileControllerProvider.notifier)
                      .refreshStudentFile(),
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retryButton),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref,
      StudentFileResponse data, AppLocalizations l10n, ThemeData theme) {
    // We define a list of tiles representing the 16 menus.
    final List<Map<String, dynamic>> menus = [
      {
        "title": l10n.sfGenelBilgiler,
        "icon": Icons.person_outline,
        "data": data.genelBilgiler.toJson(),
        "isList": false
      },
      {
        "title": l10n.sfEgitimBilgileri,
        "icon": Icons.school_outlined,
        "data": data.egitimBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfCezaBilgileri,
        "icon": Icons.gavel_outlined,
        "data": data.cezaBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfHazirlikDurumu,
        "icon": Icons.language_outlined,
        "data": data.hazirlikDurumu.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfBursVeBelgeler,
        "icon": Icons.receipt_long_outlined,
        "data": data.bursVeBelgeler.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfKulupToplulukEtk,
        "icon": Icons.groups_outlined,
        "data": data.kulupToplulukEtk.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfDigerBilgilerEtk,
        "icon": Icons.star_border_outlined,
        "data": data.digerBilgilerEtk.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfKayitDondurma,
        "icon": Icons.pause_circle_outline,
        "data": data.kayitDondurma.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfOnurYuksekOnur,
        "icon": Icons.emoji_events_outlined,
        "data": data.onurYuksekOnur.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfYonetimKuruluKarar,
        "icon": Icons.domain_verification_outlined,
        "data": data.yonetimKuruluKarar.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfSeminerBilgileri,
        "icon": Icons.co_present_outlined,
        "data": data.seminerBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfYeterlilikBilgileri,
        "icon": Icons.fact_check_outlined,
        "data": data.yeterlilikBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfProjeBilgileri,
        "icon": Icons.lightbulb_outline,
        "data": data.projeBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfTezBilgileri,
        "icon": Icons.menu_book_outlined,
        "data": data.tezBilgileri.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfArastirmaRaporlari,
        "icon": Icons.find_in_page_outlined,
        "data": data.arastirmaRaporlari.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfTezIzlemeSinavlari,
        "icon": Icons.plagiarism_outlined,
        "data": data.tezIzlemeSinavlari.map((e) => e.toJson()).toList(),
        "isList": true
      },
      {
        "title": l10n.sfTezSavunmaSinavlari,
        "icon": Icons.gavel_outlined,
        "data": data.tezSavunmaSinavlari.map((e) => e.toJson()).toList(),
        "isList": true
      },
    ];

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(studentFileControllerProvider.notifier)
            .refreshStudentFile();
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: menus.length,
        itemBuilder: (context, index) {
          final menu = menus[index];
          final rawData = menu["data"];

          // Progressive disclosure: Let's indicate if the list is empty
          bool isEmpty = false;
          if (menu["isList"] == true) {
            isEmpty = (rawData as List).isEmpty;
          }

          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: theme.colorScheme.outlineVariant.withOpacity(0.5),
              ),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: Icon(
                menu["icon"] as IconData,
                color: theme.colorScheme.primary,
                size: 28,
              ),
              title: Text(
                menu["title"] as String,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              subtitle: isEmpty
                  ? Text("Kayıt yok",
                      style: TextStyle(color: theme.colorScheme.outline))
                  : null,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => StudentFileDetailScreen(
                      title: menu["title"] as String,
                      data: menu["data"],
                      isList: menu["isList"] as bool,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
