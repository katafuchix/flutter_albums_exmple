import '../model/track.dart';
import '../model/album.dart';

abstract class HomeRepository {
  Future<List<Track>> fetchBestSellerBooks();

  Future<List<Album>> fetchFeaturedBooks();

  Future<List<Album>> fetchReleventBook({required String category});
}
