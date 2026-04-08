import 'package:isar_study/data/local_sources/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@Riverpod(keepAlive: true)
Future<void> appStartup(Ref ref) async {
  // アプリ起動前に初期化したい処理を書く
  await ref.read(isarProvider.future);
}
