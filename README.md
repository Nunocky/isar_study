# isar_plus_study

flutterの NOSQLライブラリ isar の勉強

isarは hiveの後継。さらに isar自体のアクティビティが低下したため、 isar_plusと isar_communityといったフォークが発生。ただ 2026年 4月の時点で isar_communityのアクティビティも低下しており、 isar_plus が最もアクティブな状態。

https://qiita.com/Harx02663971/items/76d0121e7ac240a97e99 の解説を参考に、 最新の flutter環境 + isar_plus に適用させる。

## build

以下のコマンドを実行して、コードジェネレーターを実行してください。
```
dart run build_runner build --delete-conflicting-outputs
```