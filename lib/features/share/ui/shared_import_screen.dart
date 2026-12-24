import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';
import 'package:rocis_recipes/features/share/recipe_import.dart';
import 'package:rocis_recipes/features/share/shared_recipe.dart';
import 'package:rocis_recipes/l10n/app_localizations.dart';

/// Opened when something is shared to the app. Reads the share with [importRecipe] and hands the draft
/// to the editor; when nothing can be read, the caption can be pasted instead.
class SharedImportScreen extends StatefulWidget {
  const SharedImportScreen({super.key, required this.shared});

  final String shared;

  @override
  State<SharedImportScreen> createState() => _SharedImportScreenState();
}

enum _Stage { page, ai, failed }

class _SharedImportScreenState extends State<SharedImportScreen> {
  _Stage _stage = _Stage.page;
  String? _detail;
  final _paste = TextEditingController();

  @override
  void dispose() {
    _paste.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _read(widget.shared));
  }

  /// Reads [text] (the share, or a pasted caption) and opens the editor with what it found.
  Future<void> _read(String text) async {
    setState(() {
      _stage = _Stage.page;
      _detail = null;
    });
    final outcome = await importRecipe(
      context,
      text,
      source: firstLinkIn(widget.shared),
      onStage: (s) {
        if (mounted && s == ImportStage.ai) setState(() => _stage = _Stage.ai);
      },
    );
    if (!mounted) return;
    final recipe = outcome.recipe;
    if (recipe == null) {
      setState(() {
        _stage = _Stage.failed;
        _detail = outcome.detail;
      });
      return;
    }
    _open(recipe, aiDraft: outcome.aiDraft, untranslated: outcome.untranslated);
  }

  void _open(Recipe draft, {bool aiDraft = false, bool untranslated = false}) {
    final l10n = AppLocalizations.of(context);
    if (untranslated || aiDraft) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            untranslated ? l10n.importNotTranslated : l10n.aiDraftNote,
          ),
        ),
      );
    }
    context.pushReplacement('/recipe-edit', extra: draft);
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text != null && mounted) setState(() => _paste.text = text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.shareImportTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (_stage != _Stage.failed) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              _stage == _Stage.page
                  ? l10n.shareImportReadingPage
                  : l10n.shareImportReadingAi,
              key: const Key('share_import_status'),
              style: theme.textTheme.titleMedium,
            ),
          ] else ...[
            Text(
              l10n.shareImportNoRecipe,
              key: const Key('share_import_error'),
              style: theme.textTheme.titleMedium,
            ),
            if (_detail != null) ...[
              const SizedBox(height: 8),
              Text(_detail!, style: theme.textTheme.bodySmall),
            ],
            const SizedBox(height: 16),
            TextField(
              key: const Key('share_import_paste'),
              controller: _paste,
              minLines: 4,
              maxLines: 10,
              decoration: InputDecoration(
                hintText: l10n.shareImportPasteHint,
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  key: const Key('share_import_clipboard'),
                  tooltip: l10n.shareImportPasteClipboard,
                  icon: const Icon(Icons.content_paste),
                  onPressed: _pasteFromClipboard,
                ),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('share_import_read_paste'),
              icon: const Icon(Icons.auto_awesome),
              label: Text(l10n.shareImportPasteAction),
              onPressed: () => _read(_paste.text),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              key: const Key('share_import_manual'),
              onPressed: () => context.pushReplacement('/recipe-edit'),
              child: Text(l10n.shareImportManual),
            ),
          ],
          const SizedBox(height: 32),
          Text(l10n.shareImportShared, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          SelectableText(
            widget.shared,
            key: const Key('share_import_text'),
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
