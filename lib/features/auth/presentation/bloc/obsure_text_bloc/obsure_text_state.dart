import 'package:equatable/equatable.dart';

abstract class ObsureTextState extends Equatable {}

class ObsureTextState1 extends ObsureTextState {
  bool obsureText;
  ObsureTextState1({required this.obsureText});
  @override
  List<Object?> get props => [obsureText];
}

class ObsureTextState2 extends ObsureTextState {
  bool obsureText;
  ObsureTextState2({required this.obsureText});
  @override
  List<Object?> get props => [obsureText];
}
