
import 'package:catpagetest/cat_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cat_model.dart';


part 'cat_event.dart';
part 'cat_state.dart';

class CatBloc extends Bloc<CatEvent, CatState> {
  final CatRepository catRepository = CatRepository();
  CatBloc() : super(CatInitial()) {
    on<GetCatEvent>((event, emit) async{
      try{
        emit(CatLoading());
        final cat = await catRepository.getCat();
        emit(CatLoaded(cat));

      }catch(e){
        emit(CatError());
      }
    });
  }
}
