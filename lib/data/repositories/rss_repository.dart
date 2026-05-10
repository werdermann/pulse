import 'package:pulse/common/result.dart';
import 'package:pulse/data/apis/rss_api.dart';
import 'package:pulse/data/models/rss_channel.dart';

class RssRepository {
  const RssRepository({required RssApi rssApi}) : _rssApi = rssApi;

  final RssApi _rssApi;

  Future<Result<RssChannel>> getChannel({required String url}) async {
    try {
      final uri = Uri.parse(url);
      final rssChannel = await _rssApi.getRssChannel(uri: uri);
      return Ok(rssChannel);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
