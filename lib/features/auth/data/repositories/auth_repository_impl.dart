import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_model.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';

/// التنفيذ الفعلي لعمليات المصادقة.
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<AuthModel> login(LoginRequestModel request) {
    return _remoteDataSource.login(request);
  }

  @override
  Future<String> register(RegisterRequestModel request) {
    return _remoteDataSource.register(request);
  }
}
