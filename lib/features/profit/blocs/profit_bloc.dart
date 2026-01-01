import 'package:bloc/bloc.dart';

part 'profit_event.dart';
part 'profit_state.dart';

class ProfitBloc extends Bloc<ProfitEvent, ProfitsState> {
  ProfitBloc() : super(ProfitInitial()) {
    on<ProfitEvent>((event, emit) {});
  }
}
