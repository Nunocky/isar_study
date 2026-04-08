import 'package:isar_plus/isar_plus.dart';
import 'package:isar_study/data/local_sources/isar.dart';
import 'package:isar_study/data/repositories/user_repository/abstract_repository.dart';
import 'package:isar_study/domains/entities/user_entity.dart';
import 'package:isar_study/domains/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class UserRepository implements AbstractUserRepository {
  UserRepository(this.ref);

  final Ref ref;

  @override
  Future<void> save(User user) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeAsync((isar) {
      final entityId = user.id ?? isar.userEntitys.autoIncrement();
      isar.userEntitys.put(user.toEntity(entityId));
    });
  }

  @override
  Future<void> delete(int userId) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeAsync((isar) {
      isar.userEntitys.delete(userId);
    });
  }

  @override
  Future<List<User>> findAll() async {
    final isar = await ref.read(isarProvider.future);
    final userEntitys = isar.userEntitys.where().findAll();
    return userEntitys.map((entity) => entity.toDomain()).toList();
  }

  @override
  Future<void> deleteAll() async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeAsync((isar) {
      isar.userEntitys.clear();
    });
  }
}

extension UserEntityMapper on UserEntity {
  /// UserEntityからUserへの変換
  User toDomain() {
    return User(
      id: this.id,
      name: name,
      age: age,
      isDrinkingAlcohol: isDrinkingAlcohol,
      homeTown: homeTown,
    );
  }
}

extension UserMapper on User {
  /// UserからUserEntityへの変換
  UserEntity toEntity(int entityId) {
    return UserEntity(id: entityId)
      ..name = name
      ..age = age
      ..isDrinkingAlcohol = isDrinkingAlcohol
      ..homeTown = homeTown;
  }
}
