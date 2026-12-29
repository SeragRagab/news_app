import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../view_models/news_cubit.dart';
import '../../view_models/settings_cubit.dart';
import '../widgets/article_card.dart';
import 'news_details_screen.dart';

class NewsScreen extends StatefulWidget {
  final String categoryId;
  final String title;
  final bool startSearch;
  const NewsScreen({
    super.key,
    required this.categoryId,
    required this.title,
    this.startSearch = false,
  });

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late bool _searching = widget.startSearch;

  Widget _roundButton(IconData icon, VoidCallback onTap) => IconButton(
    onPressed: onTap,
    icon: Icon(icon),
    style: IconButton.styleFrom(
      fixedSize: const Size(48, 48),
      backgroundColor: Theme.of(context).colorScheme.surface,
      foregroundColor: Theme.of(context).colorScheme.onSurface,
      elevation: 2,
      shadowColor: const Color(0x330F2942),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final language = context.read<SettingsCubit>().state.language;
    final theme = Theme.of(context);
    final line = theme.brightness == Brightness.dark
        ? Colors.white12
        : const Color(0xFFE0E3E7);

    return BlocProvider(
      create: (_) => NewsCubit(widget.categoryId, language)..loadSources(),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  final cubit = context.read<NewsCubit>();

                  Widget chip(String id, String name) {
                    final selected = state.selectedId == id;
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                          backgroundColor: selected
                              ? AppColors.blue
                              : theme.colorScheme.surface,
                          foregroundColor: selected
                              ? Colors.white
                              : theme.colorScheme.onSurface,
                          side: BorderSide(
                              color: selected ? AppColors.blue : line),
                        ),
                        onPressed: () => cubit.selectSource(id),
                        child: Text(name,
                            style: GoogleFonts.inter(
                                fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                    );
                  }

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
                      itemCount:
                      state.articles.length + (state.hasMore ? 1 : 0),
                      itemBuilder: (context, i) {
                        if (i == state.articles.length) {
                          return OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(48),
                              backgroundColor: theme.colorScheme.surface,
                              foregroundColor: AppColors.blue,
                              side: BorderSide(color: line),
                              shape: const RoundedRectangleBorder(),
                            ),
                            onPressed:
                            state.loadingMore ? null : cubit.loadMore,
                            icon: state.loadingMore
                                ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2),
                            )
                                : const Icon(Icons.refresh, size: 20),
                            label: Text(l.loadMore),
                          );
                        }
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NewsDetailsScreen(
                                article: state.articles[i],
                                category: widget.categoryId == 'all' ? null : widget.title,
                              ),
                            ),
                          ),
                          child: ArticleCard(
                            article: state.articles[i],
                            category: widget.categoryId == 'all'
                                ? null
                                : widget.title,
                          ),
                        );
                      },
                    );
                  }

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                        child: Row(
                          children: [
                            _roundButton(Icons.arrow_back,
                                    () => Navigator.pop(context)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _searching
                                  ? TextField(
                                autofocus: true,
                                textInputAction: TextInputAction.search,
                                onSubmitted: cubit.search,
                                decoration: InputDecoration(
                                  hintText: l.searchHint,
                                  isDense: true,
                                  border: OutlineInputBorder(
                                    borderRadius:
                                    BorderRadius.circular(24),
                                  ),
                                ),
                              )
                                  : Text(
                                widget.title,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _roundButton(
                              _searching ? Icons.close : Icons.search,
                                  () {
                                if (_searching) cubit.search('');
                                setState(() => _searching = !_searching);
                              },
                            ),
                          ],
                        ),
                      ),
                      if (state.sources.isNotEmpty)
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              chip('', l.allSources),
                              for (final s in state.sources)
                                chip(s.id, s.name),
                            ],
                          ),
                        ),
                      Divider(height: 1, color: line),
                      Expanded(child: content),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}