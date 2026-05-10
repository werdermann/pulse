import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse/data/repositories/rss_repository.dart';

part 'feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  FeedCubit({required RssRepository rssRepository})
    : _rssRepository = rssRepository,
      super(const FeedInitial());

  final RssRepository _rssRepository;
  
  
}
