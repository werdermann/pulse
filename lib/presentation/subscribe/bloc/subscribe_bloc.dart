import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse/data/repositories/rss_repository.dart';

part 'subscribe_state.dart';
part 'subscribe_event.dart';

class SubscribeBloc extends Bloc<SubscribeEvent, SubscribeState> {
  SubscribeBloc({required RssRepository rssRepository})
    : _rssRepository = rssRepository,
      super(const SubscribeState()) {
    on<SubscribeUrlChanged>((event, emit) async {
      emit(state.copyWith(rssUrl: event.url));
    }, transformer: restartable());
  }

  final RssRepository _rssRepository;

  Future<void> onUrlChanged(
    SubscribeUrlChanged event,
    Emitter<SubscribeState> emit,
  ) async {
    emit(state.copyWith(rssUrl: event.url));
    final result = await _rssRepository.getChannel(url: event.url);
  }
}
