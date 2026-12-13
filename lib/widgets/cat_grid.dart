import 'package:material_ui/material_ui.dart';

import 'package:cat_shelter/widgets/cat_card.dart';
import 'package:cat_shelter/models/cat.dart';

class CatGrid extends StatelessWidget {
  final List<Cat> cats;
  final Set<String> favoriteCatIds;
  final ValueChanged<String> onFavoriteToggle;
  final ValueChanged<Cat> onCatTap;

  const CatGrid({
    super.key,
    required this.cats,
    required this.favoriteCatIds,
    required this.onFavoriteToggle,
    required this.onCatTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 350,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        mainAxisExtent: 280,
      ),
      itemBuilder: (context, index) {
        return CatCard(
          cat: cats[index],
          isFavorite: favoriteCatIds.contains(cats[index].id),
          onFavoriteToggle: () => onFavoriteToggle(cats[index].id),
          onTap: () => onCatTap(cats[index]),
        );
      },
      itemCount: cats.length,
    );
  }
}
