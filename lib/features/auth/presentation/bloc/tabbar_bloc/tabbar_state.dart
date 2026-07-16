import 'package:cluster_hotel_booking_app/cores/enums/tabbar_enum.dart';
import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class TabbarState extends Equatable {
  SelectedItem selectedItem;

  TabbarState({required this.selectedItem});
  @override
  List<SelectedItem?> get props => [selectedItem];
}
