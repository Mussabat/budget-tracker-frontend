import 'package:go_router/go_router.dart';
import 'package:frontend/features/categories/screens/home_screen.dart';
import 'package:frontend/features/subcategories/screens/subcategory_screen.dart';
import 'package:frontend/features/transactions/screens/add_transaction_screen.dart';
import 'package:frontend/features/transactions/screens/transactions_screen.dart';
import 'package:frontend/features/history/screens/history_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/subcategories/:categoryId/:categoryName',
      builder: (context, state) {
        final categoryId = int.parse(state.pathParameters['categoryId']!);
        final categoryName = state.pathParameters['categoryName']!;
        return SubcategoryScreen(
          categoryId: categoryId,
          categoryName: categoryName,
        );
      },
    ),
    GoRoute(
      path: '/add-transaction/:subcategoryId/:categoryId',
      builder: (context, state) {
        final subcategoryId = int.parse(state.pathParameters['subcategoryId']!);
        final categoryId = int.parse(state.pathParameters['categoryId']!);
        return AddTransactionScreen(
          subcategoryId: subcategoryId,
          categoryId: categoryId,
        );
      },
    ),
    GoRoute(
      path: '/transactions/:subcategoryId/:subcategoryName/:categoryId',
      builder: (context, state) {
        final subcategoryId = int.parse(state.pathParameters['subcategoryId']!);
        final subcategoryName = state.pathParameters['subcategoryName']!;
        final categoryId = int.parse(state.pathParameters['categoryId']!);
        return TransactionsScreen(
          subcategoryId: subcategoryId,
          subcategoryName: subcategoryName,
          categoryId: categoryId,
        );
      },
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
  ],
);