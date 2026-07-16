import 'package:bloc/bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/tabbar_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/tabbar_state.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/tabbar_enum.dart';

class TabbarBloc extends Bloc<TabbarEvent, TabbarState> {
  TabbarBloc() : super(TabbarState(selectedItem: SelectedItem.item1)) {
    on<SelectedIndexEvent>((event, emit) {
      if (event.selectedItem == SelectedItem.item1) {
        emit(TabbarState(selectedItem: SelectedItem.item1));
      } else if (event.selectedItem == SelectedItem.item2) {
        emit(TabbarState(selectedItem: SelectedItem.item2));
      }
    });
  }
}
