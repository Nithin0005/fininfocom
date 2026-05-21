import 'package:flutter_test/flutter_test.dart';
import 'package:fininfo_assign/main.dart';
import 'package:fininfo_assign/features/number_grid/data/datasources/number_local_datasource.dart';
import 'package:fininfo_assign/features/number_grid/data/repositories/number_repository_impl.dart';
import 'package:fininfo_assign/features/number_grid/domain/usecases/get_highlighted_numbers.dart';

void main() {
  testWidgets('Number Matrix smoke test', (WidgetTester tester) async {
    final localDataSource = NumberLocalDataSourceImpl();
    final repository = NumberRepositoryImpl(localDataSource: localDataSource);
    final getHighlightedNumbers = GetHighlightedNumbers(repository);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(getHighlightedNumbers: getHighlightedNumbers));
    
    // Allow BLoC stream/events and animations to run to completion
    await tester.pumpAndSettle();

    // Verify that the title 'Number Matrix' is present.
    expect(find.text('Number Matrix'), findsOneWidget);

    // Verify that the matrix contains cells in the initial viewport
    expect(find.text('1'), findsWidgets);
    expect(find.text('5'), findsWidgets);

    // Verify that rule selector buttons/descriptions are present (might appear once or twice depending on selection)
    expect(find.text('Odd Numbers'), findsWidgets);
    expect(find.text('Even Numbers'), findsWidgets);
    expect(find.text('Prime Numbers'), findsWidgets);
  });
}
