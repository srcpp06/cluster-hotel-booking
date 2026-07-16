import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginFromBloc extends Bloc<LoginFromEvent, LoginFromState> {
  bool isButtonEnabled1 = false;
  bool isButtonEnabled2 = false;
  LoginFromBloc() : super(LoginFromState(isButtonEnabled: false)) {
    on<OnChangedEmailEvent>(_onChangedEmail);
    on<OnChangedPasswordEvent>(_onChangedPassword);
  }
  void _onChangedEmail(
    OnChangedEmailEvent event,
    Emitter<LoginFromState> state,
  ) {
    isButtonEnabled1 = event.value;
    emit(
      LoginFromState(isButtonEnabled: isButtonEnabled1 && isButtonEnabled2),
    );
  }

  void _onChangedPassword(
    OnChangedPasswordEvent event,
    Emitter<LoginFromState> state,
  ) {
    isButtonEnabled2 = event.value;
    emit(
      LoginFromState(isButtonEnabled: isButtonEnabled2 && isButtonEnabled1),
    );
  }
}
