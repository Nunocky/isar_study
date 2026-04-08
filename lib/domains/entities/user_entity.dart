import 'package:isar_plus/isar_plus.dart';
import 'package:isar_study/domains/home_town.dart';

part 'user_entity.g.dart';

/// Isarで扱うユーザーの情報の型
// Isarのエンティティクラスには、@collectionをつける
@collection
// @nameをつけることで、Isarのコレクション名を指定できる
@Name('User')
class UserEntity {
  UserEntity({
    required this.id,
  }); // 実際のauto-increment IDは isar.collection.autoIncrement()で生成
  final int id;
  late String name;
  late int age;
  late bool isDrinkingAlcohol;
  // 列挙型を保存できる
  @enumValue
  late HomeTown homeTown;
}
