import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/api/api_manager.dart';
import '../models/article.dart';
import '../models/source.dart';

class NewsState {
  final List<Source> sources;
  final List<Article> articles;
  final String selectedId;
  final bool loading, failed, loadingMore, hasMore;

  const NewsState({
    this.sources = const [],
    this.articles = const [],
    this.selectedId = '',
    this.loading = true,
    this.failed = false,
    this.loadingMore = false,
    this.hasMore = false,
  });
}

class NewsCubit extends Cubit<NewsState> {
  final String categoryId;
  String language;
  String _query = '';
  int _page = 1;
  int _request = 0;

  NewsCubit(this.categoryId, this.language) : super(const NewsState());

  Future<void> loadSources() async {
    emit(const NewsState());
    try {
      var sources = await ApiManager.getSources(categoryId, language);
      if (sources.isEmpty && language == 'ar') {
        language = 'en';
        sources = await ApiManager.getSources(categoryId, language);
      }
      if (isClosed) return;
      emit(NewsState(sources: sources));
      await selectSource('');
    } catch (_) {
      if (!isClosed) emit(const NewsState(loading: false, failed: true));
    }
  }

  Future<void> search(String query) async {
    _query = query.trim();
    if (state.sources.isNotEmpty) await selectSource(state.selectedId);
  }

  Future<List<Article>> _fetch(String id, int page) async {
    final ids = id.isEmpty
        ? state.sources.take(20).map((s) => s.id).join(',')
        : id;
    if (ids.isEmpty) return [];
    return ApiManager.getNewsBySourceId(
        sourceId: ids, language: language, page: page, query: _query);
  }

  Future<void> selectSource(String id) async {
    final request = ++_request;
    final sources = state.sources;
    _page = 1;
    emit(NewsState(sources: sources, selectedId: id));
    try {
      final articles = await _fetch(id, 1);
      if (isClosed || request != _request) return;
      emit(NewsState(
          sources: sources,
          selectedId: id,
          articles: articles,
          loading: false,
          hasMore: articles.isNotEmpty));
    } catch (_) {
      if (isClosed || request != _request) return;
      emit(NewsState(
          sources: sources, selectedId: id, loading: false, failed: true));
    }
  }

  Future<void> loadMore() async {
    if (state.loadingMore || !state.hasMore) return;
    final request = _request;
    final old = state;

    NewsState copy(List<Article> articles,
        {bool loadingMore = false, bool hasMore = true}) =>
        NewsState(
            sources: old.sources,
            selectedId: old.selectedId,
            articles: articles,
            loading: false,
            loadingMore: loadingMore,
            hasMore: hasMore);

    emit(copy(old.articles, loadingMore: true));
    try {
      final more = await _fetch(old.selectedId, _page + 1);
      if (isClosed || request != _request) return;
      _page++;
      // الخطة المجانية آخرها 100 خبر = 5 صفحات
      emit(copy([...old.articles, ...more],
          hasMore: more.isNotEmpty && _page < 5));
    } catch (_) {
      if (isClosed || request != _request) return;
      emit(copy(old.articles));
    }
  }
}