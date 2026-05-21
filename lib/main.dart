import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/app_colors.dart';
import 'features/number_grid/data/datasources/number_local_datasource.dart';
import 'features/number_grid/data/repositories/number_repository_impl.dart';
import 'features/number_grid/domain/entities/highlight_rule.dart';
import 'features/number_grid/domain/usecases/get_highlighted_numbers.dart';
import 'features/number_grid/presentation/bloc/number_grid_bloc.dart';
import 'features/number_grid/presentation/bloc/number_grid_event.dart';
import 'features/number_grid/presentation/pages/number_grid_page.dart';

void main() {
  // Initialize Clean Architecture Dependencies
  final localDataSource = NumberLocalDataSourceImpl();
  final repository = NumberRepositoryImpl(localDataSource: localDataSource);
  final getHighlightedNumbers = GetHighlightedNumbers(repository);

  runApp(
    MyApp(
      getHighlightedNumbers: getHighlightedNumbers,
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetHighlightedNumbers getHighlightedNumbers;
  const MyApp({
    super.key,
    required this.getHighlightedNumbers,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Matrix Pattern Visualizer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accentLight,
          surface: AppColors.surface,
          error: Colors.redAccent,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Premium fallback font
      ),
      home: BlocProvider(
        create: (context) => NumberGridBloc(
          getHighlightedNumbers: getHighlightedNumbers,
        )..add(const LoadGridNumbersEvent(rule: HighlightRule.odd)),
        child: const NumberGridPage(),
      ),
    );
  }
}
