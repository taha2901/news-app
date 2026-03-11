// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:news_app/core/utils/theme/app_colors.dart';
// import 'package:news_app/core/views/widgets/article_widget_item.dart';
// import 'package:news_app/features/search/cubit/search_cubit.dart';

// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   final TextEditingController _searchController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final searchCubit = BlocProvider.of<SearchCubit>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Search'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(
//           vertical: 8.0,
//           horizontal: 16.0,
//         ),
//         child: Column(
//           children: [
//             const SizedBox(height: 16),
//             TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 hintText: 'Search by title',
//                 prefixIcon: const Icon(Icons.search),
//                 suffixIcon: BlocBuilder<SearchCubit, SearchState>(
//                   bloc: searchCubit,
//                   buildWhen: (previous, current) =>
//                       current is Searching ||
//                       current is SearchResultsLoaded ||
//                       current is SearchResultsError,
//                   builder: (context, state) {
//                     if (state is Searching) {
//                       return const TextButton(
//                         onPressed: null,
//                         child: Text('Search'),
//                       );
//                     }
//                     return TextButton(
//                       onPressed: () async =>
//                           await searchCubit.search(_searchController.text),
//                       child: const Text('Search'),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: BlocBuilder<SearchCubit, SearchState>(
//                 bloc: searchCubit,
//                 buildWhen: (previous, current) =>
//                     current is SearchResultsLoaded ||
//                     current is SearchResultsError ||
//                     current is Searching,
//                 builder: (context, state) {
//                   if (state is Searching) {
//                     return const Center(
//                       child: CircularProgressIndicator.adaptive(),
//                     );
//                   } else if (state is SearchResultsLoaded) {
//                     final articles = state.articles;
//                     if (articles.isEmpty) {
//                       return const Center(
//                         child: Text('No articles found'),
//                       );
//                     }
//                     return ListView.separated(
//                       itemCount: articles.length,
//                       separatorBuilder: (context, index) =>
//                           const SizedBox(height: 16),
//                       itemBuilder: (_, index) {
//                         final article = articles[index];
//                         return ArticleWidgetItem(
//                           article: article,
//                           isSmaller: true,
//                         );
//                       },
//                     );
//                   } else if (state is SearchResultsError) {
//                     return Center(
//                       child: Text(state.message),
//                     );
//                   } else {
//                     return const Center(
//                       child: Text('Search for articles'),
//                     );
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/views/widgets/article_widget_item.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchCubit = BlocProvider.of<SearchCubit>(context);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Search',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for news...',
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  prefixIcon: Icon(Icons.search_rounded, color: Colors.grey[600]),
                  suffixIcon: BlocBuilder<SearchCubit, SearchState>(
                    bloc: searchCubit,
                    buildWhen: (previous, current) =>
                        current is Searching ||
                        current is SearchResultsLoaded ||
                        current is SearchResultsError,
                    builder: (context, state) {
                      if (state is Searching) {
                        return const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }
                      return IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.search_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        onPressed: () => searchCubit.search(_searchController.text),
                      );
                    },
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                onSubmitted: (value) => searchCubit.search(value),
              ),
            ),
          ),
          // Results
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              bloc: searchCubit,
              buildWhen: (previous, current) =>
                  current is SearchResultsLoaded ||
                  current is SearchResultsError ||
                  current is Searching,
              builder: (context, state) {
                if (state is Searching) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is SearchResultsLoaded) {
                  final articles = state.articles;
                  if (articles.isEmpty) {
                    return _EmptyState(
                      icon: Icons.search_off_rounded,
                      message: 'No articles found',
                      subtitle: 'Try different keywords',
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: articles.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (_, index) {
                      final article = articles[index];
                      return ArticleWidgetItem(
                        article: article,
                        isSmaller: true,
                      );
                    },
                  );
                } else if (state is SearchResultsError) {
                  return _EmptyState(
                    icon: Icons.error_outline_rounded,
                    message: 'Something went wrong',
                    subtitle: state.message,
                  );
                } else {
                  return _EmptyState(
                    icon: Icons.search_rounded,
                    message: 'Search for articles',
                    subtitle: 'Enter keywords to find news',
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.message,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}