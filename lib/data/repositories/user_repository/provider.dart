import 'package:isar_study/data/repositories/user_repository/repository.dart';
import 'package:isar_study/data/repositories/user_repository/abstract_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@Riverpod(keepAlive: true)
AbstractUserRepository userRepository(Ref ref) {
  return UserRepository(ref);
}
