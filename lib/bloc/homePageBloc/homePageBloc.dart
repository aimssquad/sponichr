import 'package:bloc/bloc.dart';

part 'homePageEvent.dart';
part 'homePageState.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState>{
  HomePageBloc(): super(InItHomePageState()){

  }
}