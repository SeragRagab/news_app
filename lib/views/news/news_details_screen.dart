import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/article.dart';

class NewsDetailsScreen extends StatelessWidget {
  final Article article;
  final String? category;
  const NewsDetailsScreen({super.key, required this.article, this.category});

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

  Future<void> _copyLink(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context)!.linkCopied;
    await Clipboard.setData(ClipboardData(text: article.url));
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _tag(String text, Color bg, Color color) => Container(
    color: bg,
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Text(text,
        style: GoogleFonts.inter(
            fontSize: 12, fontWeight: FontWeight.w500, color: color)),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final text = theme.colorScheme.onSurface;
    final grey = isDark ? const Color(0xFF95ADCC) : const Color(0xFF49607C);

    var date = '';
    final published = article.publishedAt;
    if (published != null) {
      final d = DateTime.now().difference(published);
      final ago = d.inMinutes < 60
          ? l.minutesAgo(d.inMinutes)
          : d.inHours < 24
          ? l.hoursAgo(d.inHours)
          : l.daysAgo(d.inDays);
      final day = MaterialLocalizations.of(context)
          .formatMediumDate(published.toLocal());
      date = '$day • $ago';
    }
    final content =
    article.content.replaceAll(RegExp(r'\[\+\d+ chars\]'), '').trim();

    Widget round(IconData icon, VoidCallback onTap) => IconButton(
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        fixedSize: const Size(48, 48),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: text,
        elevation: 4,
        shadowColor: const Color(0x660F2942),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 11,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const ColoredBox(color: AppColors.navy),
                            if (article.image.isNotEmpty)
                              Image.network(
                                article.image,
                                fit: BoxFit.cover,
                                webHtmlElementStrategy:
                                WebHtmlElementStrategy.prefer,
                                errorBuilder: (_, _, _) =>
                                const SizedBox.shrink(),
                              ),
                            Positioned(
                              top: 16,
                              left: 16,
                              right: 16,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  round(Icons.arrow_back,
                                          () => Navigator.pop(context)),
                                  round(Icons.share_outlined,
                                          () => _copyLink(context)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(spacing: 8, children: [
                              _tag(article.sourceName, const Color(0xFFFFEDE6),
                                  const Color(0xFF783200)),
                              if (category != null)
                                _tag(category!, const Color(0xFFEFEFFF),
                                    const Color(0xFF002682)),
                            ]),
                            const SizedBox(height: 16),
                            Text(article.title,
                                style: GoogleFonts.plusJakartaSans(
                                    fontSize: 24,
                                    height: 1.33,
                                    fontWeight: FontWeight.w700,
                                    color: text)),
                            const SizedBox(height: 16),
                            Text(
                              [
                                if (article.author.isNotEmpty)
                                  l.byAuthor(article.author),
                                if (date.isNotEmpty) date,
                              ].join('  •  '),
                              style: GoogleFonts.inter(
                                  fontSize: 12, color: grey),
                            ),
                            const SizedBox(height: 24),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: const [
                                  BoxShadow(
                                      color: Color(0x0F0F2942),
                                      blurRadius: 16,
                                      offset: Offset(0, 4)),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(article.description,
                                      style: GoogleFonts.inter(
                                          fontSize: 14,
                                          height: 1.57,
                                          color: text)),
                                  const SizedBox(height: 16),
                                  Text(content,
                                      style: GoogleFonts.inter(
                                          fontSize: 14,
                                          height: 1.57,
                                          color: grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: theme.colorScheme.surface,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.orange,
                      foregroundColor: AppColors.navy,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: () => _openArticle(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l.readFull,
                            style: GoogleFonts.inter(
                                fontSize: 14, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 8),
                        const Icon(Icons.open_in_new, size: 20),
                      ],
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