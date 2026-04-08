// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// _IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, invalid_use_of_protected_member, lines_longer_than_80_chars, constant_identifier_names, avoid_js_rounded_ints, no_leading_underscores_for_local_identifiers, require_trailing_commas, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_in_if_null_operators, library_private_types_in_public_api, prefer_const_constructors
// ignore_for_file: type=lint

extension GetUserEntityCollection on Isar {
  IsarCollection<int, UserEntity> get userEntitys => this.collection();
}

final UserEntitySchema = IsarGeneratedSchema(
  schema: IsarSchema(
    name: 'User',
    idName: 'id',
    embedded: false,
    properties: [
      IsarPropertySchema(name: 'name', type: IsarType.string),
      IsarPropertySchema(name: 'age', type: IsarType.long),
      IsarPropertySchema(name: 'isDrinkingAlcohol', type: IsarType.bool),
      IsarPropertySchema(
        name: 'homeTown',
        type: IsarType.byte,

        enumMap: {
          "Tokyo": 0,
          "Osaka": 1,
          "Kyoto": 2,
          "Sapporo": 3,
          "Fukuoka": 4,
          "Sendai": 5,
        },
      ),
    ],
    indexes: [],
  ),
  converter: IsarObjectConverter<int, UserEntity>(
    serialize: serializeUserEntity,
    deserialize: deserializeUserEntity,
    deserializeProperty: deserializeUserEntityProp,
  ),
  getEmbeddedSchemas: () => [],
);

@isarProtected
int serializeUserEntity(IsarWriter writer, UserEntity object) {
  IsarCore.writeString(writer, 1, object.name);
  IsarCore.writeLong(writer, 2, object.age);
  IsarCore.writeBool(writer, 3, value: object.isDrinkingAlcohol);
  IsarCore.writeByte(writer, 4, object.homeTown.index);
  return object.id;
}

@isarProtected
UserEntity deserializeUserEntity(IsarReader reader) {
  final int _id;
  _id = IsarCore.readId(reader);
  final object = UserEntity(id: _id);
  object.name = IsarCore.readString(reader, 1) ?? '';
  object.age = IsarCore.readLong(reader, 2);
  object.isDrinkingAlcohol = IsarCore.readBool(reader, 3);
  {
    if (IsarCore.readNull(reader, 4)) {
      object.homeTown = HomeTown.Tokyo;
    } else {
      object.homeTown =
          _userEntityHomeTown[IsarCore.readByte(reader, 4)] ?? HomeTown.Tokyo;
    }
  }
  return object;
}

@isarProtected
dynamic deserializeUserEntityProp(IsarReader reader, int property) {
  switch (property) {
    case 0:
      return IsarCore.readId(reader);
    case 1:
      return IsarCore.readString(reader, 1) ?? '';
    case 2:
      return IsarCore.readLong(reader, 2);
    case 3:
      return IsarCore.readBool(reader, 3);
    case 4:
      {
        if (IsarCore.readNull(reader, 4)) {
          return HomeTown.Tokyo;
        } else {
          return _userEntityHomeTown[IsarCore.readByte(reader, 4)] ??
              HomeTown.Tokyo;
        }
      }
    default:
      throw ArgumentError('Unknown property: $property');
  }
}

sealed class _UserEntityUpdate {
  bool call({
    required int id,
    String? name,
    int? age,
    bool? isDrinkingAlcohol,
    HomeTown? homeTown,
  });
}

class _UserEntityUpdateImpl implements _UserEntityUpdate {
  const _UserEntityUpdateImpl(this.collection);

  final IsarCollection<int, UserEntity> collection;

  @override
  bool call({
    required int id,
    Object? name = ignore,
    Object? age = ignore,
    Object? isDrinkingAlcohol = ignore,
    Object? homeTown = ignore,
  }) {
    return collection.updateProperties(
          [id],
          {
            if (name != ignore) 1: name as String?,
            if (age != ignore) 2: age as int?,
            if (isDrinkingAlcohol != ignore) 3: isDrinkingAlcohol as bool?,
            if (homeTown != ignore) 4: homeTown as HomeTown?,
          },
        ) >
        0;
  }
}

sealed class _UserEntityUpdateAll {
  int call({
    required List<int> id,
    String? name,
    int? age,
    bool? isDrinkingAlcohol,
    HomeTown? homeTown,
  });
}

class _UserEntityUpdateAllImpl implements _UserEntityUpdateAll {
  const _UserEntityUpdateAllImpl(this.collection);

  final IsarCollection<int, UserEntity> collection;

  @override
  int call({
    required List<int> id,
    Object? name = ignore,
    Object? age = ignore,
    Object? isDrinkingAlcohol = ignore,
    Object? homeTown = ignore,
  }) {
    return collection.updateProperties(id, {
      if (name != ignore) 1: name as String?,
      if (age != ignore) 2: age as int?,
      if (isDrinkingAlcohol != ignore) 3: isDrinkingAlcohol as bool?,
      if (homeTown != ignore) 4: homeTown as HomeTown?,
    });
  }
}

extension UserEntityUpdate on IsarCollection<int, UserEntity> {
  _UserEntityUpdate get update => _UserEntityUpdateImpl(this);

  _UserEntityUpdateAll get updateAll => _UserEntityUpdateAllImpl(this);
}

sealed class _UserEntityQueryUpdate {
  int call({
    String? name,
    int? age,
    bool? isDrinkingAlcohol,
    HomeTown? homeTown,
  });
}

class _UserEntityQueryUpdateImpl implements _UserEntityQueryUpdate {
  const _UserEntityQueryUpdateImpl(this.query, {this.limit});

  final IsarQuery<UserEntity> query;
  final int? limit;

  @override
  int call({
    Object? name = ignore,
    Object? age = ignore,
    Object? isDrinkingAlcohol = ignore,
    Object? homeTown = ignore,
  }) {
    return query.updateProperties(limit: limit, {
      if (name != ignore) 1: name as String?,
      if (age != ignore) 2: age as int?,
      if (isDrinkingAlcohol != ignore) 3: isDrinkingAlcohol as bool?,
      if (homeTown != ignore) 4: homeTown as HomeTown?,
    });
  }
}

extension UserEntityQueryUpdate on IsarQuery<UserEntity> {
  _UserEntityQueryUpdate get updateFirst =>
      _UserEntityQueryUpdateImpl(this, limit: 1);

  _UserEntityQueryUpdate get updateAll => _UserEntityQueryUpdateImpl(this);
}

class _UserEntityQueryBuilderUpdateImpl implements _UserEntityQueryUpdate {
  const _UserEntityQueryBuilderUpdateImpl(this.query, {this.limit});

  final QueryBuilder<UserEntity, UserEntity, QOperations> query;
  final int? limit;

  @override
  int call({
    Object? name = ignore,
    Object? age = ignore,
    Object? isDrinkingAlcohol = ignore,
    Object? homeTown = ignore,
  }) {
    final q = query.build();
    try {
      return q.updateProperties(limit: limit, {
        if (name != ignore) 1: name as String?,
        if (age != ignore) 2: age as int?,
        if (isDrinkingAlcohol != ignore) 3: isDrinkingAlcohol as bool?,
        if (homeTown != ignore) 4: homeTown as HomeTown?,
      });
    } finally {
      q.close();
    }
  }
}

extension UserEntityQueryBuilderUpdate
    on QueryBuilder<UserEntity, UserEntity, QOperations> {
  _UserEntityQueryUpdate get updateFirst =>
      _UserEntityQueryBuilderUpdateImpl(this, limit: 1);

  _UserEntityQueryUpdate get updateAll =>
      _UserEntityQueryBuilderUpdateImpl(this);
}

const _userEntityHomeTown = {
  0: HomeTown.Tokyo,
  1: HomeTown.Osaka,
  2: HomeTown.Kyoto,
  3: HomeTown.Sapporo,
  4: HomeTown.Fukuoka,
  5: HomeTown.Sendai,
};

extension UserEntityQueryFilter
    on QueryBuilder<UserEntity, UserEntity, QFilterCondition> {
  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> idEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 0, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> idGreaterThan(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(property: 0, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  idGreaterThanOrEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(property: 0, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> idLessThan(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(LessCondition(property: 0, value: value));
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  idLessThanOrEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(property: 0, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> idBetween(
    int lower,
    int upper,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(property: 0, lower: lower, upper: upper),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 1, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  nameGreaterThanOrEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameLessThan(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessCondition(property: 1, value: value, caseSensitive: caseSensitive),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  nameLessThanOrEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(
          property: 1,
          lower: lower,
          upper: upper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        StartsWithCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EndsWithCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        ContainsCondition(
          property: 1,
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        MatchesCondition(
          property: 1,
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const EqualCondition(property: 1, value: ''),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const GreaterCondition(property: 1, value: ''),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> ageEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 2, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> ageGreaterThan(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(property: 2, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  ageGreaterThanOrEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(property: 2, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> ageLessThan(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(LessCondition(property: 2, value: value));
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  ageLessThanOrEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(property: 2, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> ageBetween(
    int lower,
    int upper,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(property: 2, lower: lower, upper: upper),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  isDrinkingAlcoholEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 3, value: value),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> homeTownEqualTo(
    HomeTown value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        EqualCondition(property: 4, value: value.index),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  homeTownGreaterThan(HomeTown value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterCondition(property: 4, value: value.index),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  homeTownGreaterThanOrEqualTo(HomeTown value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        GreaterOrEqualCondition(property: 4, value: value.index),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> homeTownLessThan(
    HomeTown value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessCondition(property: 4, value: value.index),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition>
  homeTownLessThanOrEqualTo(HomeTown value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        LessOrEqualCondition(property: 4, value: value.index),
      );
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterFilterCondition> homeTownBetween(
    HomeTown lower,
    HomeTown upper,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        BetweenCondition(property: 4, lower: lower.index, upper: upper.index),
      );
    });
  }
}

extension UserEntityQueryObject
    on QueryBuilder<UserEntity, UserEntity, QFilterCondition> {}

extension UserEntityQuerySortBy
    on QueryBuilder<UserEntity, UserEntity, QSortBy> {
  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(0);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(0, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByNameDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByIsDrinkingAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy>
  sortByIsDrinkingAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByHomeTown() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(4);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> sortByHomeTownDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(4, sort: Sort.desc);
    });
  }
}

extension UserEntityQuerySortThenBy
    on QueryBuilder<UserEntity, UserEntity, QSortThenBy> {
  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(0);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(0, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByNameDesc({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(1, sort: Sort.desc, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(2, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByIsDrinkingAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy>
  thenByIsDrinkingAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(3, sort: Sort.desc);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByHomeTown() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(4);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterSortBy> thenByHomeTownDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(4, sort: Sort.desc);
    });
  }
}

extension UserEntityQueryWhereDistinct
    on QueryBuilder<UserEntity, UserEntity, QDistinct> {
  QueryBuilder<UserEntity, UserEntity, QAfterDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(1, caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterDistinct> distinctByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(2);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterDistinct>
  distinctByIsDrinkingAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(3);
    });
  }

  QueryBuilder<UserEntity, UserEntity, QAfterDistinct> distinctByHomeTown() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(4);
    });
  }
}

extension UserEntityQueryProperty1
    on QueryBuilder<UserEntity, UserEntity, QProperty> {
  QueryBuilder<UserEntity, int, QAfterProperty> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(0);
    });
  }

  QueryBuilder<UserEntity, String, QAfterProperty> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<UserEntity, int, QAfterProperty> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<UserEntity, bool, QAfterProperty> isDrinkingAlcoholProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }

  QueryBuilder<UserEntity, HomeTown, QAfterProperty> homeTownProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(4);
    });
  }
}

extension UserEntityQueryProperty2<R>
    on QueryBuilder<UserEntity, R, QAfterProperty> {
  QueryBuilder<UserEntity, (R, int), QAfterProperty> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(0);
    });
  }

  QueryBuilder<UserEntity, (R, String), QAfterProperty> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<UserEntity, (R, int), QAfterProperty> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<UserEntity, (R, bool), QAfterProperty>
  isDrinkingAlcoholProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }

  QueryBuilder<UserEntity, (R, HomeTown), QAfterProperty> homeTownProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(4);
    });
  }
}

extension UserEntityQueryProperty3<R1, R2>
    on QueryBuilder<UserEntity, (R1, R2), QAfterProperty> {
  QueryBuilder<UserEntity, (R1, R2, int), QOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(0);
    });
  }

  QueryBuilder<UserEntity, (R1, R2, String), QOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(1);
    });
  }

  QueryBuilder<UserEntity, (R1, R2, int), QOperations> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(2);
    });
  }

  QueryBuilder<UserEntity, (R1, R2, bool), QOperations>
  isDrinkingAlcoholProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(3);
    });
  }

  QueryBuilder<UserEntity, (R1, R2, HomeTown), QOperations> homeTownProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addProperty(4);
    });
  }
}
