import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ObsureTextBloc extends Bloc<ObsureTextEvent, ObsureTextState> {
  ObsureTextBloc() : super(ObsureTextState1(obsureText: true)) {
    on<ObsureStateEvent1>(_visiblityTextEvent1);
    on<ObsureStateEvent2>(_visiblityTextEvent2);
  }
  ObsureTextState1 textState1 = ObsureTextState1(obsureText: true);
  ObsureTextState2 textState2 = ObsureTextState2(obsureText: true);

  void _visiblityTextEvent1(
    ObsureStateEvent1 event,
    Emitter<ObsureTextState> emit,
  ) {
    if (state is ObsureTextState1) textState1 = state as ObsureTextState1;
    emit(ObsureTextState1(obsureText: !textState1.obsureText));
  }

  void _visiblityTextEvent2(
    ObsureStateEvent2 event,
    Emitter<ObsureTextState> emit,
  ) {
    if (state is ObsureTextState2) textState2 = state as ObsureTextState2;
    emit(ObsureTextState2(obsureText: !textState2.obsureText));
  }
}
