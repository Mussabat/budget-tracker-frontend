import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api/api_service.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/categories/cubit/category_cubit.dart';
import 'package:frontend/features/subcategories/cubit/subcategory_cubit.dart';
import 'package:frontend/features/transactions/cubit/transaction_cubit.dart';
import 'package:frontend/features/history/cubit/history_cubit.dart';
import 'package:frontend/router/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CategoryCubit(apiService)),
        BlocProvider(create: (_) => SubcategoryCubit(apiService)),
        BlocProvider(create: (_) => TransactionCubit(apiService)),
        BlocProvider(create: (_) => HistoryCubit(apiService)),
      ],
      child: MaterialApp.router(
        title: 'Budget Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        routerConfig: appRouter,
      ),
    );
  }
}