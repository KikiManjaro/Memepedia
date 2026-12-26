import 'package:flutter/material.dart';
import 'package:memepedia/loading.dart';
import 'package:memepedia/memelistview.dart';
import 'package:memepedia/theme.dart';

class CustomSearchDelegate extends SearchDelegate {
  CustomSearchDelegate({this.contextPage});

  BuildContext contextPage;

  // In-memory recent searches (persisting would need shared_preferences)
  static final List<String> _recentSearches = [];

  static const List<String> _trendingHints = [
    'Distracted Boyfriend',
    'Drake Hotline Bling',
    'Surprised Pikachu',
    'Woman Yelling at Cat',
    'This is Fine',
    'Stonks',
  ];

  @override
  String get searchFieldLabel => 'Enter a meme name';

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: theme.appBarTheme.copyWith(
        backgroundColor: AppTheme.darkColor,
        iconTheme: const IconThemeData(color: AppTheme.brightColor),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: AppTheme.brightColor),
      ),
      textTheme: theme.textTheme.apply(
          bodyColor: AppTheme.brightColor, displayColor: AppTheme.brightColor),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          tooltip: 'Clear',
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_arrow,
        progress: transitionAnimation,
      ),
      tooltip: 'Back',
      onPressed: () {
        close(context, null);
      },
    );
  }

  void _addToHistory(String term) {
    final trimmed = term.trim();
    if (trimmed.isEmpty) return;
    _recentSearches.remove(trimmed);
    _recentSearches.insert(0, trimmed);
    if (_recentSearches.length > 10) _recentSearches.removeLast();
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.trim().isEmpty) {
      return _buildEmptyQuery(context);
    }
    _addToHistory(query);
    return FutureBuilder<MemeListView>(
      future: MemeListView.createSearching(query.trim()),
      builder: (BuildContext context, AsyncSnapshot<MemeListView> snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.waiting:
            return const Center(child: CustomLoading());
          default:
            if (snapshot.hasError) {
              return _buildError(context, snapshot.error.toString());
            }
            final data = snapshot.data;
            if (data == null) {
              return _buildEmptyResults(context);
            }
            return data;
        }
      },
    );
  }

  Widget _buildEmptyQuery(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.search, size: 48, color: AppTheme.brightAccent),
            SizedBox(height: 12),
            Text('Type a meme name to search',
                style: TextStyle(color: AppTheme.brightColor, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyResults(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sentiment_dissatisfied,
                size: 48, color: AppTheme.brightAccent),
            const SizedBox(height: 12),
            Text('No results for "$query"',
                style:
                    const TextStyle(color: AppTheme.brightColor, fontSize: 16)),
            const SizedBox(height: 8),
            const Text('Try a different spelling or a shorter term',
                style: TextStyle(color: AppTheme.brightColor, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                size: 48, color: AppTheme.darkAccent),
            const SizedBox(height: 12),
            Text('Search failed: $error',
                style: const TextStyle(color: AppTheme.brightColor),
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.brightAccent),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              onPressed: () => showResults(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      final items =
          _recentSearches.isNotEmpty ? _recentSearches : _trendingHints;
      final isRecent = _recentSearches.isNotEmpty;
      return Container(
        color: AppTheme.darkColor,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                isRecent ? 'Recent searches' : 'Try searching for',
                style: const TextStyle(
                    color: AppTheme.brightAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 12),
              ),
            ),
            ...items.map((s) => ListTile(
                  leading: Icon(isRecent ? Icons.history : Icons.trending_up,
                      color: AppTheme.brightColor),
                  title: Text(s,
                      style: const TextStyle(color: AppTheme.brightColor)),
                  trailing: isRecent
                      ? IconButton(
                          icon: const Icon(Icons.close,
                              size: 18, color: AppTheme.brightColor),
                          onPressed: () {
                            _recentSearches.remove(s);
                            // Force rebuild via showSuggestions
                            showSuggestions(context);
                          },
                        )
                      : null,
                  onTap: () {
                    query = s;
                    showResults(context);
                  },
                )),
            if (isRecent)
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextButton(
                  onPressed: () {
                    _recentSearches.clear();
                    showSuggestions(context);
                  },
                  child: const Text('Clear history',
                      style: TextStyle(color: AppTheme.brightAccent)),
                ),
              ),
          ],
        ),
      );
    }

    // Filter trending + recent by current query as inline suggestions
    final lower = query.toLowerCase();
    final filtered = [..._recentSearches, ..._trendingHints]
        .where((e) => e.toLowerCase().contains(lower))
        .toSet()
        .take(8)
        .toList();

    if (filtered.isEmpty) {
      return Container(
        color: AppTheme.darkColor,
        child: Center(
          child: Text('No suggestions for "$query"',
              style: const TextStyle(color: AppTheme.brightColor)),
        ),
      );
    }

    return Container(
      color: AppTheme.darkColor,
      child: ListView.builder(
        itemCount: filtered.length,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.search, color: AppTheme.brightColor),
          title: Text(filtered[index],
              style: const TextStyle(color: AppTheme.brightColor)),
          onTap: () {
            query = filtered[index];
            showResults(context);
          },
        ),
      ),
    );
  }
}
