import 'package:equatable/equatable.dart';

class LoginFromState extends Equatable {
  bool isButtonEnabled;

  LoginFromState({required this.isButtonEnabled});

  @override
  List<bool?> get props => [isButtonEnabled];
}
