import 'package:cluster_hotel_booking_app/cores/enums/tabbar_enum.dart';

abstract class TabbarEvent {}

class SelectedIndexEvent extends TabbarEvent {
  SelectedItem selectedItem;
  SelectedIndexEvent({required this.selectedItem});
}
