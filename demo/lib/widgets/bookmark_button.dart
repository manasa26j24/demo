import 'package:material_ui/material_ui.dart';

import '../services/bookmark_store.dart';
import '../theme/app_theme.dart';

/// App-bar icon button that toggles and persists a right or guide bookmark
/// with a loading indicator while saving and Retry feedback on storage errors.
class BookmarkIconButton extends StatefulWidget {
  const BookmarkIconButton({
    super.key,
    required this.itemId,
    required this.isRight,
  });

  final String itemId;
  final bool isRight;

  @override
  State<BookmarkIconButton> createState() => _BookmarkIconButtonState();
}

class _BookmarkIconButtonState extends State<BookmarkIconButton> {
  bool _saving = false;

  Future<void> _handleToggle() async {
    if (_saving) return;
    setState(() => _saving = true);

    final store = BookmarkStore.instance;
    final (nowSaved, persisted) = widget.isRight
        ? await store.toggleRightWithStatus(widget.itemId)
        : await store.toggleGuideWithStatus(widget.itemId);

    if (!mounted) return;
    setState(() => _saving = false);

    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (persisted) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            nowSaved ? 'Saved to bookmarks' : 'Removed from bookmarks',
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFDC2626),
          content: const Text('Could not save bookmark locally.'),
          action: SnackBarAction(
            label: 'Retry',
            textColor: AppColors.white,
            onPressed: _handleToggle,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = BookmarkStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final saved = widget.isRight
            ? store.isRightBookmarked(widget.itemId)
            : store.isGuideBookmarked(widget.itemId);

        if (_saving) {
          return const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.emerald),
              ),
            ),
          );
        }

        return IconButton(
          tooltip: saved ? 'Remove bookmark' : 'Bookmark',
          icon: Icon(
            saved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
            color: AppColors.emerald,
          ),
          onPressed: _handleToggle,
        );
      },
    );
  }
}
