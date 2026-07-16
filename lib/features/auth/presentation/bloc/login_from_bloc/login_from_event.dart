abstract class LoginFromEvent {}

class OnChangedEmailEvent extends LoginFromEvent {
  bool value;
  OnChangedEmailEvent({required this.value});
}

class OnChangedPasswordEvent extends LoginFromEvent {
  bool value;
  OnChangedPasswordEvent({required this.value});
}
