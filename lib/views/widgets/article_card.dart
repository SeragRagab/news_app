import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';
import '../../models/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final String? category;
  const ArticleCard({super.key, required this.article, this.category});

  String _ago(AppLocalizations l) {
    final date = article.publishedAt;
    if (date == null) return '';
    final d = DateTime.now().difference(date);
    if (d.inMinutes < 60) return l.minutesAgo(d.inMinutes);
    if (d.inHours < 24) return l.hoursAgo(d.inHours);
    return l.daysAgo(d.inDays);
  }

  Widget _tag(String text, Color bg, Color color) => Container(
    color: bg,
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    child: Text(text,
        style: GoogleFonts.inter(
            fontSize: 12, fontWeight: FontWeight.w500, color: color)),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final grey = theme.brightness == Brightness.dark
        ? const Color(0xFF95ADCC)
        : const Color(0xFF49607C);
    const placeholder = ColoredBox(
        color: Color(0xFFEEF1F5),
        child: Center(child: Icon(Icons.image, color: Colors.grey)));

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0F0F2942), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: article.image.isEmpty
                  ? placeholder
                  : Image.network(
                article.image,
                fit: BoxFit.cover,
                webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                errorBuilder: (_, _, _) => placeholder,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _tag(article.sourceName, const Color(0xFFFFEDE6),
                  const Color(0xFF783200)),
              if (category != null)
                _tag(category!, const Color(0xFFEFEFFF),
                    const Color(0xFF002682)),
              Text('• ${_ago(AppLocalizations.of(context)!)}',
                  style: GoogleFonts.inter(fontSize: 12, color: grey)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            article.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              height: 1.5,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}