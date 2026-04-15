import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/personal_info_model.dart';
import '../../../../core/utils/input_formatters.dart';
import '../../data/personal_info_repository.dart';

// --- Shared Helper Widget ---
class _DataField extends StatelessWidget {
  final String label;
  final String value;
  final bool isEmpty;

  const _DataField(
      {required this.label, required this.value, this.isEmpty = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MergeSemantics(
      child: Semantics(
        label: '$label: $value',
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isEmpty
                          ? theme.colorScheme.outline
                          : theme.colorScheme.onSurface,
                      fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- Base Card Template ---
class _InfoCardBase extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final VoidCallback? onEdit;

  const _InfoCardBase({
    required this.title,
    required this.icon,
    required this.child,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: onEdit != null ? '$title, düzenlenebilir' : '$title, salt okunur',
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
                color: theme.colorScheme.outlineVariant.withOpacity(0.5)),
          ),
          color: theme.colorScheme.surface,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Row
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(icon, size: 20, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    if (onEdit != null)
                      Semantics(
                        button: true,
                        label: '$title düzenle',
                        onTapHint: 'Bu alanı düzenlemek için çift dokunun',
                        child: IconButton(
                          icon: const ExcludeSemantics(
                            child: Icon(Icons.edit_outlined, size: 20),
                          ),
                          color: theme.colorScheme.primary,
                          tooltip: l10n.editButtonTooltip,
                          onPressed: onEdit,
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                  ],
                ),
                const Divider(height: 24),
                // Content
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- Concrete Cards ---

class ContactInfoCard extends ConsumerWidget {
  final ContactInfo contact;

  const ContactInfoCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _InfoCardBase(
        title: l10n.contactInfoCardTitle,
        icon: Icons.contact_phone_outlined,
        onEdit: () => _showContactEditSheet(context, ref, contact, l10n),
        child: Column(
          children: [
            _DataField(
                label: l10n.phone1Label,
                value: contact.phone1.isNotEmpty
                    ? contact.phone1
                    : l10n.notSpecified,
                isEmpty: contact.phone1.isEmpty),
            if (contact.phone2.isNotEmpty)
              _DataField(label: l10n.phone2Label, value: contact.phone2),
            const SizedBox(height: 8),
            _DataField(
                label: l10n.email1Label,
                value: contact.email1.isNotEmpty
                    ? contact.email1
                    : l10n.notSpecified,
                isEmpty: contact.email1.isEmpty),
            if (contact.email2.isNotEmpty)
              _DataField(label: l10n.email2Label, value: contact.email2),
          ],
        ));
  }
}

class AddressInfoCard extends StatelessWidget {
  final AddressData address;

  const AddressInfoCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return _InfoCardBase(
        title: l10n.addressInfoCardTitle,
        icon: Icons.location_on_outlined,
        // Address usually not editable from standard UI or requires complex postback. Mocking for now.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.residentialAddressLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(address.residential.address.isNotEmpty
                ? address.residential.address
                : l10n.notSpecified),
            if (address.residential.city.isNotEmpty)
              Text(
                  "${address.residential.district} / ${address.residential.city}"),
            const SizedBox(height: 16),
            Text(l10n.familyAddressLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(address.family.address.isNotEmpty
                ? address.family.address
                : l10n.notSpecified),
            if (address.family.city.isNotEmpty)
              Text("${address.family.district} / ${address.family.city}"),
          ],
        ));
  }
}

class FinancialInfoCard extends ConsumerWidget {
  final FinancialInfo financial;

  const FinancialInfoCard({super.key, required this.financial});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _InfoCardBase(
        title: l10n.financialInfoCardTitle,
        icon: Icons.account_balance_wallet_outlined,
        onEdit: () => _showFinancialEditSheet(context, ref, financial, l10n),
        // onEdit: () => _showFinancialEditSheet(context), // To be implemented later
        child: Column(
          children: [
            _DataField(
                label: l10n.bankNameLabel,
                value: financial.bankName.isNotEmpty
                    ? financial.bankName
                    : l10n.notSpecified,
                isEmpty: financial.bankName.isEmpty),
            if (financial.branchName.isNotEmpty)
              _DataField(label: "Şube Adı", value: financial.branchName),
            if (financial.branchCode.isNotEmpty)
              _DataField(label: "Şube Kodu", value: financial.branchCode),
            if (financial.accountNumber.isNotEmpty)
              _DataField(
                  label: "Hesap Numarası", value: financial.accountNumber),
            _DataField(
                label: l10n.ibanLabel,
                value: financial.iban.isNotEmpty
                    ? financial.iban
                    : l10n.notSpecified,
                isEmpty: financial.iban.isEmpty),
          ],
        ));
  }
}

class OtherInfoCard extends ConsumerWidget {
  final ContactInfo contact;

  const OtherInfoCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _InfoCardBase(
        title: "DİĞER BİLGİLER",
        icon: Icons.info_outline,
        onEdit: () => _showOtherEditSheet(context, ref, contact, l10n),
        child: Column(
          children: [
            _DataField(
                label: "3. Cep Telefonu",
                value: contact.phone3.isNotEmpty
                    ? contact.phone3
                    : l10n.notSpecified,
                isEmpty: contact.phone3.isEmpty),
            _DataField(
                label: "Sosyal Medya",
                value: contact.socialMedia.isNotEmpty
                    ? contact.socialMedia
                    : l10n.notSpecified,
                isEmpty: contact.socialMedia.isEmpty),
            _DataField(
                label: "Web Sayfası",
                value: contact.web.isNotEmpty ? contact.web : l10n.notSpecified,
                isEmpty: contact.web.isEmpty),
            _DataField(
                label: "ORCİD",
                value: contact.orcid.isNotEmpty
                    ? contact.orcid
                    : l10n.notSpecified,
                isEmpty: contact.orcid.isEmpty),
          ],
        ));
  }
}

// --- Bottom Sheets ---

void _showContactEditSheet(BuildContext context, WidgetRef ref,
    ContactInfo contact, AppLocalizations l10n) {
  final phone1Controller = TextEditingController(text: contact.phone1);
  final phone2Controller = TextEditingController(text: contact.phone2);
  final email1Controller = TextEditingController(text: contact.email1);
  final email2Controller = TextEditingController(text: contact.email2);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      bool isLoading = false;
      return StatefulBuilder(builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.updateContactInfoSheetTitle,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: phone1Controller,
                  decoration: InputDecoration(
                      labelText: l10n.phone1Label,
                      border: const OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [PhoneInputFormatter()],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phone2Controller,
                  decoration: InputDecoration(
                      labelText: l10n.phone2Label,
                      border: const OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [PhoneInputFormatter()],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: email1Controller,
                  decoration: InputDecoration(
                      labelText: l10n.email1Label,
                      border: const OutlineInputBorder()),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: email2Controller,
                  decoration: InputDecoration(
                      labelText: l10n.email2Label,
                      border: const OutlineInputBorder()),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          setState(() => isLoading = true);
                          try {
                            final repo =
                                ref.read(personalInfoRepositoryProvider);
                            await repo.updatePersonalInfo({
                              'phone1': phone1Controller.text,
                              'phone2': phone2Controller.text,
                              'email1': email1Controller.text,
                              'email2': email2Controller.text,
                            });
                            ref.invalidate(personalInfoProvider);
                            if (context.mounted) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Kişisel bilgileriniz başarıyla güncellendi.'),
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('Hata: $e'),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.error,
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } finally {
                            if (context.mounted) {
                              setState(() => isLoading = false);
                            }
                          }
                        },
                  child: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(l10n.saveButton),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      });
    },
  );
}

void _showFinancialEditSheet(BuildContext context, WidgetRef ref,
    FinancialInfo financial, AppLocalizations l10n) {
  final bankNameController = TextEditingController(text: financial.bankName);
  final ibanController = TextEditingController(text: financial.iban);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      bool isLoading = false;
      return StatefulBuilder(builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.updateBankInfoSheetTitle,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: bankNameController,
                  decoration: InputDecoration(
                      labelText: l10n.bankNameLabel,
                      border: const OutlineInputBorder()),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: ibanController,
                  decoration: InputDecoration(
                      labelText: l10n.ibanLabel,
                      border: const OutlineInputBorder()),
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [IbanInputFormatter()],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          setState(() => isLoading = true);
                          try {
                            final repo =
                                ref.read(personalInfoRepositoryProvider);
                            await repo.updatePersonalInfo({
                              'bank_name': bankNameController.text,
                              'iban': ibanController.text,
                            });
                            ref.invalidate(personalInfoProvider);
                            if (context.mounted) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Banka bilgileriniz başarıyla güncellendi.'),
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('Hata: $e'),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.error,
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } finally {
                            if (context.mounted) {
                              setState(() => isLoading = false);
                            }
                          }
                        },
                  child: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(l10n.saveButton),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      });
    },
  );
}

void _showOtherEditSheet(BuildContext context, WidgetRef ref,
    ContactInfo contact, AppLocalizations l10n) {
  final phone3Controller = TextEditingController(text: contact.phone3);
  final socialMediaController =
      TextEditingController(text: contact.socialMedia);
  final webController = TextEditingController(text: contact.web);
  final orcidController = TextEditingController(text: contact.orcid);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      bool isLoading = false;
      return StatefulBuilder(builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Diğer Bilgileri Güncelle",
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: phone3Controller,
                  decoration: const InputDecoration(
                      labelText: "3. Cep Telefonu",
                      border: OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [PhoneInputFormatter()],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: socialMediaController,
                  decoration: const InputDecoration(
                      labelText: "Sosyal Medya", border: OutlineInputBorder()),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: webController,
                  decoration: const InputDecoration(
                      labelText: "Web Sayfası", border: OutlineInputBorder()),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: orcidController,
                  decoration: const InputDecoration(
                      labelText: "ORCİD", border: OutlineInputBorder()),
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          setState(() => isLoading = true);
                          try {
                            final repo =
                                ref.read(personalInfoRepositoryProvider);
                            await repo.updatePersonalInfo({
                              'phone3': phone3Controller.text,
                              'social_media': socialMediaController.text,
                              'web': webController.text,
                              'orcid': orcidController.text,
                            });
                            ref.invalidate(personalInfoProvider);
                            if (context.mounted) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Diğer bilgiler başarıyla güncellendi.'),
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('Hata: $e'),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.error,
                                    behavior: SnackBarBehavior.floating),
                              );
                            }
                          } finally {
                            if (context.mounted) {
                              setState(() => isLoading = false);
                            }
                          }
                        },
                  child: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(l10n.saveButton),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      });
    },
  );
}
