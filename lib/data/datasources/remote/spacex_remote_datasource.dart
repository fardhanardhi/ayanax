library spacex_api;

import 'package:http/http.dart';

import 'src/spacex_remote_endpoints.dart';
import 'src/spacex_remote_requestor.dart';

class SpacexRemoteDatasource {
  final _req = SpacexRemoteRequestor();

  /// Capsules
  Future<Response> getAllCapsules() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.capsules);
  }

  Future<Response> getCapsuleById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.capsules, id: id);
  }

  Future<Response> queryCapsules({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.capsules,
      query: query,
      header: headers,
    );
  }

  /// Company
  Future<Response> getCompany() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.company);
  }

  /// Crews
  Future<Response> getAllCrews() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.crew);
  }

  Future<Response> getCrewById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.crew, id: id);
  }

  Future<Response> queryCrews({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.crew,
      query: query,
      header: headers,
    );
  }

  /// Dragons
  Future<Response> getAllDragons() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.dragons);
  }

  Future<Response> getDragonById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.dragons, id: id);
  }

  Future<Response> queryDragons({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.dragons,
      query: query,
      header: headers,
    );
  }

  /// History
  Future<Response> getAllHistory() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.history);
  }

  Future<Response> getHistoryById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.history, id: id);
  }

  Future<Response> queryHistory({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.history,
      query: query,
      header: headers,
    );
  }

  /// Landpads
  Future<Response> getAllLandpads() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.landpads);
  }

  Future<Response> getLandpadById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.landpads, id: id);
  }

  Future<Response> queryLandpads({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.landpads,
      query: query,
      header: headers,
    );
  }

  /// Launches
  Future<Response> getAllLaunches() {
    return _req.getMethod(SpacexRemoteEndpoints.launches);
  }

  Future<Response> getLaunchById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.launches, id: id);
  }

  Future<Response> queryLaunches({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.launches,
      query: query,
      header: headers,
    );
  }

  /// Launchpads
  Future<Response> getAllLaunchPads() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.launchpads);
  }

  Future<Response> getLaunchPadById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.launchpads, id: id);
  }

  Future<Response> queryLaunchPad({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.launchpads,
      query: query,
      header: headers,
    );
  }

  /// Payloads
  Future<Response> getAllPayloads() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.payloads);
  }

  Future<Response> getPayloadsById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.payloads, id: id);
  }

  Future<Response> queryPayloads({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.payloads,
      query: query,
      header: headers,
    );
  }

  /// Rockets
  Future<Response> getAllRockets() {
    return _req.getMethod(SpacexRemoteEndpoints.rockets);
  }

  Future<Response> getRocketById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.rockets, id: id);
  }

  Future<Response> queryRockets({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.rockets,
      query: query,
      header: headers,
    );
  }

  /// Roadster
  Future<Response> getRoadster() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.roadster);
  }

  /// Ships
  Future<Response> getAllShips() {
    return _req.getMethod(SpacexRemoteEndpoints.ships);
  }

  Future<Response> getShipsById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.ships, id: id);
  }

  Future<Response> queryShips({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.ships,
      query: query,
      header: headers,
    );
  }

  /// Starlinks
  Future<Response> getAllStarlinks() {
    return _req.getData(endpoint: SpacexRemoteEndpoints.starlink);
  }

  Future<Response> getStarlinkById({required String id}) {
    return _req.getData(endpoint: SpacexRemoteEndpoints.starlink, id: id);
  }

  Future<Response> queryStarlinks({
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) {
    return _req.getData(
      endpoint: SpacexRemoteEndpoints.starlink,
      query: query,
      header: headers,
    );
  }
}
