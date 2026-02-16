import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../l10n/generated/app_localizations.dart';

class SmartCaptchaRow extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String? captchaBase64;
  final bool isLoading;
  final String? errorText;
  final VoidCallback onRefresh;
  final VoidCallback onSubmitted;

  const SmartCaptchaRow({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.captchaBase64,
    required this.isLoading,
    required this.onRefresh,
    required this.onSubmitted,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Captcha Input
        Expanded(
          flex: 4,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => onSubmitted(),
            decoration: InputDecoration(
              labelText: l10n.captchaLabel,
              hintText: l10n.captchaHint,
              errorText: errorText,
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

        // Captcha Image
        Expanded(
          flex: 3,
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
                onTap: onRefresh,
                borderRadius: BorderRadius.circular(12),
                child: isLoading
                    ? const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : captchaBase64 != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              base64Decode(captchaBase64!),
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
