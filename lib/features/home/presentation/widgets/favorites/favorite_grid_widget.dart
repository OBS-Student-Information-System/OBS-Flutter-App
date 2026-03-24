import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/favorite_modules_provider.dart';
import '../../../domain/home_module_id.dart';
import '../../../../../l10n/generated/app_localizations.dart';
import 'edit_favorites_sheet.dart';
import 'favorite_cell_widget.dart';
import 'favorite_module_definition.dart';

class FavoriteGridWidget extends ConsumerWidget {
  const FavoriteGridWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final favorites = ref.watch(favoriteModulesProvider);
    final allModules = buildFavoriteModuleDefinitions(context);
    final byId = <HomeModuleId, FavoriteModuleDefinition>{
      for (final m in allModules) m.id: m,
    };

    final selectedModules = favorites
        .map((id) => byId[id])
        .whereType<FavoriteModuleDefinition>()
        .toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: selectedModules.length + 1,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        if (index == selectedModules.length) {
          return FavoriteCellWidget.add(
            label: l10n.favoritesAddButton,
            onTap: () => showEditFavoritesSheet(
              context,
              ref,
              allModules: allModules,
              selectedModules: favorites,
            ),
          );
        }

        final item = selectedModules[index];
        return FavoriteCellWidget.module(
          icon: item.icon,
          label: item.label,
          color: item.color,
          onTap: item.onTap,
        );
      },
    );
  }
}
