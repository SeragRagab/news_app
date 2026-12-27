import 'package:flutter/material.dart';
import '../../models/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final date = article.publishedAt == null
        ? ''
        : MaterialLocalizations.of(context)
        .formatMediumDate(article.publishedAt!.toLocal());
    const placeholder =
    SizedBox(height: 180, child: Center(child: Icon(Icons.image)));

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          article.image.isEmpty
              ? placeholder
              : Image.network(
            article.image,
            height: 180,
            fit: BoxFit.cover,
            webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
            errorBuilder: (_, _, _) => placeholder,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${article.sourceName} • $date',
                    style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 8),
                Text(article.title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}