import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../l10n/app_localizations.dart';
import '../../view_models/news_cubit.dart';
import '../../view_models/settings_cubit.dart';
import '../widgets/article_card.dart';
import 'news_details_screen.dart';

class NewsScreen extends StatelessWidget {
  final String categoryId;
  final String title;
  const NewsScreen({super.key, required this.categoryId, required this.title});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final language = context.read<SettingsCubit>().state.language;

    return BlocProvider(
      create: (_) => NewsCubit(categoryId, language)..loadSources(),
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: BlocBuilder<NewsCubit, NewsState>(
          builder: (context, state) {
            final cubit = context.read<NewsCubit>();

            Widget chip(String id, String name) => Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: ChoiceChip(
                label: Text(name),
                selected: state.selectedId == id,
                onSelected: (_) => cubit.selectSource(id),
              ),
            );

            Widget content;
            if (state.loading) {
              content = const Center(child: CircularProgressIndicator());
            } else if (state.failed) {
              content = Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.loadError),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => state.sources.isEmpty
                          ? cubit.loadSources()
                          : cubit.selectSource(state.selectedId),
                      child: Text(l.retry),
                    ),
                  ],
                ),
              );
            } else if (state.articles.isEmpty) {
              content = Center(child: Text(l.noArticles));
            } else {
              content = ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.articles.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, i) {
                  if (i == state.articles.length) {
                    return OutlinedButton(
                      onPressed: state.loadingMore ? null : cubit.loadMore,
                      child: state.loadingMore
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : Text(l.loadMore),
                    );
                  }
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            NewsDetailsScreen(article: state.articles[i]),
                      ),
                    ),
                    child: ArticleCard(article: state.articles[i]),
                  );
                },
              );
            }

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: TextField(
                    textInputAction: TextInputAction.search,
                    onSubmitted: cubit.search,
                    onChanged: (v) {
                      if (v.isEmpty) cubit.search('');
                    },
                    decoration: InputDecoration(
                      hintText: l.searchHint,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                ),
                if (state.sources.isNotEmpty)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        chip('', l.allSources),
                        for (final s in state.sources) chip(s.id, s.name),
                      ],
                    ),
                  ),
                Expanded(child: content),
              ],
            );
          },
        ),
      ),
    );
  }
}