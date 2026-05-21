import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_highlighted_numbers.dart';
import 'number_grid_event.dart';
import 'number_grid_state.dart';

class NumberGridBloc extends Bloc<NumberGridEvent, NumberGridState> {
  final GetHighlightedNumbers getHighlightedNumbers;

  NumberGridBloc({required this.getHighlightedNumbers})
      : super(const NumberGridInitial()) {
    on<LoadGridNumbersEvent>(_onLoadGridNumbers);
  }

  void _onLoadGridNumbers(
    LoadGridNumbersEvent event,
    Emitter<NumberGridState> emit,
  ) {
    // For maximum smoothness and speed on a small dataset (1-100),
    // we bypass a persistent loading spinner to avoid UI flicker,
    // and instead perform the calculation instantly. If the previous state
    // was not loaded yet, we can show a quick loading state.
    if (state is! NumberGridLoaded) {
      emit(const NumberGridLoading());
    }
    
    try {
      final numbers = getHighlightedNumbers.execute(
        rule: event.rule,
        start: 1,
        end: 100,
      );
      emit(NumberGridLoaded(numbers: numbers, activeRule: event.rule));
    } catch (e) {
      emit(NumberGridError(message: 'Failed to process numbers: ${e.toString()}'));
    }
  }
}
