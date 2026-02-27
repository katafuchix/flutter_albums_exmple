import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../core/service/api_service.dart';
import 'home_repository.dart';
import '../model/search_result.dart';
import '../model/track.dart';
import '../model/album.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final ApiService _apiService;

  HomeRepositoryImpl(this._apiService);

  @override
  Future<List<Track>> fetchBestSellerBooks() async {
    final data = await _apiService.get(endPoint: 'MvvmExampleApi.json');
    return SearchResult.fromJson(data).tracks;
  }

  @override
  Future<List<Album>> fetchFeaturedBooks() async {
    var data = await _apiService.get(endPoint: 'MvvmExampleApi.json');
    return SearchResult.fromJson(data).albums;
  }

  @override
  Future<List<Album>> fetchReleventBook({required String category}) async {
    var data = await _apiService.get(endPoint: 'MvvmExampleApi.json');
    return SearchResult.fromJson(data).albums;
  }
}
