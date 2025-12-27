import 'package:cinemapedia/infrastructure/datasources/drift_datasource_impl.dart';
import 'package:cinemapedia/infrastructure/repositories/local_storage_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider =
    Provider((ref) => LocalStorageRepositoryImpl(DriftDatasourceImpl()));
