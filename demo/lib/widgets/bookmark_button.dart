import 'package:material_ui/material_ui.dart';

import '../services/bookmark_store.dart';
import '../theme/app_theme.dart';

/// App-bar icon button that toggles and persists a right or guide bookmark.
class BookmarkIconButton extends StatelessWidget {
  const BookmarkIconButton({
    super.key,
    required this.itemId,
    required this.isRight,
  });

  final String itemId;
  final bool isRight;

  @override
  Widget build(BuildContext context) {
    final store = BookmarkStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final saved = isRight
            ? store.isRightBookmarked(itemId)
            : store.isGuideBookmarked(itemId);

        return IconButton(
          tooltip: saved ? 'Remove bookmark' : 'Bookmark',
          icon: Icon(
            saved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
            color: AppColors.emerald,
          ),
          onPressed: () async {
            final nowSaved = isRight
                ? await store.toggleRight(itemId)
                : await store.toggleGuide(itemId);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    nowSaved
                        ? 'Saved to bookmarks'
                        : 'Removed from bookmarks',
                  ),
                ),
              );
          },
        );
      },
    );
  }
}
