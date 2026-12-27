import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/article.dart';

class NewsDetailsScreen extends StatelessWidget {
  final Article article;
  const NewsDetailsScreen({super.key, required this.article});

  Future<void> _openArticle(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context)!.cannotOpen;
    final uri = Uri.tryParse(article.url);
    var opened = false;
    if (uri != null && article.url.isNotEmpty) {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final date = article.publishedAt == null
        ? ''
        : MaterialLocalizations.of(context)
        .formatMediumDate(article.publishedAt!.toLocal());
    // NewsAPI بيقص المحتوى ويضيف [+123 chars] فبنشيلها
    final content =
    article.content.replaceAll(RegExp(r'\[\+\d+ chars\]'), '');

    return Scaffold(
      appBar: AppBar(title: Text(article.sourceName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (article.image.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                article.image,
                height: 220,
                fit: BoxFit.cover,
                webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          const SizedBox(height: 16),
          Text(article.title,
              style:
              const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text([article.author, date].where((e) => e.isNotEmpty).join(' • ')),
          const SizedBox(height: 16),
          Text(article.description,
              style: const TextStyle(fontSize: 16, height: 1.6)),
          const SizedBox(height: 12),
          Text(content, style: const TextStyle(height: 1.6)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: AppColors.navy,
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () => _openArticle(context),
            icon: const Icon(Icons.open_in_new),
            label: Text(l.readFull),
          ),
        ),
      ),
    );
  }
}