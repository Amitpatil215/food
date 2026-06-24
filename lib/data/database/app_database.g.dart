// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodItemsTable extends FoodItems
    with TableInfo<$FoodItemsTable, FoodItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imagePathMeta =
      const VerificationMeta('imagePath');
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
      'image_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imageSourceMeta =
      const VerificationMeta('imageSource');
  @override
  late final GeneratedColumn<String> imageSource = GeneratedColumn<String>(
      'image_source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isCustomMeta =
      const VerificationMeta('isCustom');
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
      'is_custom', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_custom" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
      'tags', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kcalPer100gMeta =
      const VerificationMeta('kcalPer100g');
  @override
  late final GeneratedColumn<double> kcalPer100g = GeneratedColumn<double>(
      'kcal_per100g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _proteinPer100gMeta =
      const VerificationMeta('proteinPer100g');
  @override
  late final GeneratedColumn<double> proteinPer100g = GeneratedColumn<double>(
      'protein_per100g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _fatPer100gMeta =
      const VerificationMeta('fatPer100g');
  @override
  late final GeneratedColumn<double> fatPer100g = GeneratedColumn<double>(
      'fat_per100g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _carbsPer100gMeta =
      const VerificationMeta('carbsPer100g');
  @override
  late final GeneratedColumn<double> carbsPer100g = GeneratedColumn<double>(
      'carbs_per100g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _sugarGMeta = const VerificationMeta('sugarG');
  @override
  late final GeneratedColumn<double> sugarG = GeneratedColumn<double>(
      'sugar_g', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sodiumMgMeta =
      const VerificationMeta('sodiumMg');
  @override
  late final GeneratedColumn<double> sodiumMg = GeneratedColumn<double>(
      'sodium_mg', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _calciumMgMeta =
      const VerificationMeta('calciumMg');
  @override
  late final GeneratedColumn<double> calciumMg = GeneratedColumn<double>(
      'calcium_mg', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _ironMgMeta = const VerificationMeta('ironMg');
  @override
  late final GeneratedColumn<double> ironMg = GeneratedColumn<double>(
      'iron_mg', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _fibreGMeta = const VerificationMeta('fibreG');
  @override
  late final GeneratedColumn<double> fibreG = GeneratedColumn<double>(
      'fibre_g', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _vitaminsMeta =
      const VerificationMeta('vitamins');
  @override
  late final GeneratedColumn<String> vitamins = GeneratedColumn<String>(
      'vitamins', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _defaultPortionGMeta =
      const VerificationMeta('defaultPortionG');
  @override
  late final GeneratedColumn<double> defaultPortionG = GeneratedColumn<double>(
      'default_portion_g', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _satietyScoreMeta =
      const VerificationMeta('satietyScore');
  @override
  late final GeneratedColumn<double> satietyScore = GeneratedColumn<double>(
      'satiety_score', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.5));
  static const VerificationMeta _satietyMinutesMeta =
      const VerificationMeta('satietyMinutes');
  @override
  late final GeneratedColumn<int> satietyMinutes = GeneratedColumn<int>(
      'satiety_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(90));
  static const VerificationMeta _glycemicProfileMeta =
      const VerificationMeta('glycemicProfile');
  @override
  late final GeneratedColumn<String> glycemicProfile = GeneratedColumn<String>(
      'glycemic_profile', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('medium'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        imagePath,
        imageSource,
        isCustom,
        tags,
        kcalPer100g,
        proteinPer100g,
        fatPer100g,
        carbsPer100g,
        sugarG,
        sodiumMg,
        calciumMg,
        ironMg,
        fibreG,
        vitamins,
        defaultPortionG,
        satietyScore,
        satietyMinutes,
        glycemicProfile,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_items';
  @override
  VerificationContext validateIntegrity(Insertable<FoodItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(_imagePathMeta,
          imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta));
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('image_source')) {
      context.handle(
          _imageSourceMeta,
          imageSource.isAcceptableOrUnknown(
              data['image_source']!, _imageSourceMeta));
    } else if (isInserting) {
      context.missing(_imageSourceMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(_isCustomMeta,
          isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta));
    }
    if (data.containsKey('tags')) {
      context.handle(
          _tagsMeta, tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta));
    } else if (isInserting) {
      context.missing(_tagsMeta);
    }
    if (data.containsKey('kcal_per100g')) {
      context.handle(
          _kcalPer100gMeta,
          kcalPer100g.isAcceptableOrUnknown(
              data['kcal_per100g']!, _kcalPer100gMeta));
    } else if (isInserting) {
      context.missing(_kcalPer100gMeta);
    }
    if (data.containsKey('protein_per100g')) {
      context.handle(
          _proteinPer100gMeta,
          proteinPer100g.isAcceptableOrUnknown(
              data['protein_per100g']!, _proteinPer100gMeta));
    } else if (isInserting) {
      context.missing(_proteinPer100gMeta);
    }
    if (data.containsKey('fat_per100g')) {
      context.handle(
          _fatPer100gMeta,
          fatPer100g.isAcceptableOrUnknown(
              data['fat_per100g']!, _fatPer100gMeta));
    } else if (isInserting) {
      context.missing(_fatPer100gMeta);
    }
    if (data.containsKey('carbs_per100g')) {
      context.handle(
          _carbsPer100gMeta,
          carbsPer100g.isAcceptableOrUnknown(
              data['carbs_per100g']!, _carbsPer100gMeta));
    } else if (isInserting) {
      context.missing(_carbsPer100gMeta);
    }
    if (data.containsKey('sugar_g')) {
      context.handle(_sugarGMeta,
          sugarG.isAcceptableOrUnknown(data['sugar_g']!, _sugarGMeta));
    }
    if (data.containsKey('sodium_mg')) {
      context.handle(_sodiumMgMeta,
          sodiumMg.isAcceptableOrUnknown(data['sodium_mg']!, _sodiumMgMeta));
    }
    if (data.containsKey('calcium_mg')) {
      context.handle(_calciumMgMeta,
          calciumMg.isAcceptableOrUnknown(data['calcium_mg']!, _calciumMgMeta));
    }
    if (data.containsKey('iron_mg')) {
      context.handle(_ironMgMeta,
          ironMg.isAcceptableOrUnknown(data['iron_mg']!, _ironMgMeta));
    }
    if (data.containsKey('fibre_g')) {
      context.handle(_fibreGMeta,
          fibreG.isAcceptableOrUnknown(data['fibre_g']!, _fibreGMeta));
    }
    if (data.containsKey('vitamins')) {
      context.handle(_vitaminsMeta,
          vitamins.isAcceptableOrUnknown(data['vitamins']!, _vitaminsMeta));
    }
    if (data.containsKey('default_portion_g')) {
      context.handle(
          _defaultPortionGMeta,
          defaultPortionG.isAcceptableOrUnknown(
              data['default_portion_g']!, _defaultPortionGMeta));
    }
    if (data.containsKey('satiety_score')) {
      context.handle(
          _satietyScoreMeta,
          satietyScore.isAcceptableOrUnknown(
              data['satiety_score']!, _satietyScoreMeta));
    }
    if (data.containsKey('satiety_minutes')) {
      context.handle(
          _satietyMinutesMeta,
          satietyMinutes.isAcceptableOrUnknown(
              data['satiety_minutes']!, _satietyMinutesMeta));
    }
    if (data.containsKey('glycemic_profile')) {
      context.handle(
          _glycemicProfileMeta,
          glycemicProfile.isAcceptableOrUnknown(
              data['glycemic_profile']!, _glycemicProfileMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      imagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_path'])!,
      imageSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_source'])!,
      isCustom: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_custom'])!,
      tags: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tags'])!,
      kcalPer100g: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}kcal_per100g'])!,
      proteinPer100g: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}protein_per100g'])!,
      fatPer100g: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fat_per100g'])!,
      carbsPer100g: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}carbs_per100g'])!,
      sugarG: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}sugar_g'])!,
      sodiumMg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}sodium_mg'])!,
      calciumMg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}calcium_mg'])!,
      ironMg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}iron_mg'])!,
      fibreG: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fibre_g'])!,
      vitamins: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vitamins'])!,
      defaultPortionG: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}default_portion_g'])!,
      satietyScore: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}satiety_score'])!,
      satietyMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}satiety_minutes'])!,
      glycemicProfile: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}glycemic_profile'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FoodItemsTable createAlias(String alias) {
    return $FoodItemsTable(attachedDatabase, alias);
  }
}

class FoodItem extends DataClass implements Insertable<FoodItem> {
  final String id;
  final String name;
  final String imagePath;
  final String imageSource;
  final bool isCustom;
  final String tags;
  final double kcalPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double carbsPer100g;
  final double sugarG;
  final double sodiumMg;
  final double calciumMg;
  final double ironMg;
  final double fibreG;
  final String vitamins;
  final double defaultPortionG;
  final double satietyScore;
  final int satietyMinutes;
  final String glycemicProfile;
  final DateTime createdAt;
  const FoodItem(
      {required this.id,
      required this.name,
      required this.imagePath,
      required this.imageSource,
      required this.isCustom,
      required this.tags,
      required this.kcalPer100g,
      required this.proteinPer100g,
      required this.fatPer100g,
      required this.carbsPer100g,
      required this.sugarG,
      required this.sodiumMg,
      required this.calciumMg,
      required this.ironMg,
      required this.fibreG,
      required this.vitamins,
      required this.defaultPortionG,
      required this.satietyScore,
      required this.satietyMinutes,
      required this.glycemicProfile,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['image_path'] = Variable<String>(imagePath);
    map['image_source'] = Variable<String>(imageSource);
    map['is_custom'] = Variable<bool>(isCustom);
    map['tags'] = Variable<String>(tags);
    map['kcal_per100g'] = Variable<double>(kcalPer100g);
    map['protein_per100g'] = Variable<double>(proteinPer100g);
    map['fat_per100g'] = Variable<double>(fatPer100g);
    map['carbs_per100g'] = Variable<double>(carbsPer100g);
    map['sugar_g'] = Variable<double>(sugarG);
    map['sodium_mg'] = Variable<double>(sodiumMg);
    map['calcium_mg'] = Variable<double>(calciumMg);
    map['iron_mg'] = Variable<double>(ironMg);
    map['fibre_g'] = Variable<double>(fibreG);
    map['vitamins'] = Variable<String>(vitamins);
    map['default_portion_g'] = Variable<double>(defaultPortionG);
    map['satiety_score'] = Variable<double>(satietyScore);
    map['satiety_minutes'] = Variable<int>(satietyMinutes);
    map['glycemic_profile'] = Variable<String>(glycemicProfile);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FoodItemsCompanion toCompanion(bool nullToAbsent) {
    return FoodItemsCompanion(
      id: Value(id),
      name: Value(name),
      imagePath: Value(imagePath),
      imageSource: Value(imageSource),
      isCustom: Value(isCustom),
      tags: Value(tags),
      kcalPer100g: Value(kcalPer100g),
      proteinPer100g: Value(proteinPer100g),
      fatPer100g: Value(fatPer100g),
      carbsPer100g: Value(carbsPer100g),
      sugarG: Value(sugarG),
      sodiumMg: Value(sodiumMg),
      calciumMg: Value(calciumMg),
      ironMg: Value(ironMg),
      fibreG: Value(fibreG),
      vitamins: Value(vitamins),
      defaultPortionG: Value(defaultPortionG),
      satietyScore: Value(satietyScore),
      satietyMinutes: Value(satietyMinutes),
      glycemicProfile: Value(glycemicProfile),
      createdAt: Value(createdAt),
    );
  }

  factory FoodItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodItem(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      imageSource: serializer.fromJson<String>(json['imageSource']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      tags: serializer.fromJson<String>(json['tags']),
      kcalPer100g: serializer.fromJson<double>(json['kcalPer100g']),
      proteinPer100g: serializer.fromJson<double>(json['proteinPer100g']),
      fatPer100g: serializer.fromJson<double>(json['fatPer100g']),
      carbsPer100g: serializer.fromJson<double>(json['carbsPer100g']),
      sugarG: serializer.fromJson<double>(json['sugarG']),
      sodiumMg: serializer.fromJson<double>(json['sodiumMg']),
      calciumMg: serializer.fromJson<double>(json['calciumMg']),
      ironMg: serializer.fromJson<double>(json['ironMg']),
      fibreG: serializer.fromJson<double>(json['fibreG']),
      vitamins: serializer.fromJson<String>(json['vitamins']),
      defaultPortionG: serializer.fromJson<double>(json['defaultPortionG']),
      satietyScore: serializer.fromJson<double>(json['satietyScore']),
      satietyMinutes: serializer.fromJson<int>(json['satietyMinutes']),
      glycemicProfile: serializer.fromJson<String>(json['glycemicProfile']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'imagePath': serializer.toJson<String>(imagePath),
      'imageSource': serializer.toJson<String>(imageSource),
      'isCustom': serializer.toJson<bool>(isCustom),
      'tags': serializer.toJson<String>(tags),
      'kcalPer100g': serializer.toJson<double>(kcalPer100g),
      'proteinPer100g': serializer.toJson<double>(proteinPer100g),
      'fatPer100g': serializer.toJson<double>(fatPer100g),
      'carbsPer100g': serializer.toJson<double>(carbsPer100g),
      'sugarG': serializer.toJson<double>(sugarG),
      'sodiumMg': serializer.toJson<double>(sodiumMg),
      'calciumMg': serializer.toJson<double>(calciumMg),
      'ironMg': serializer.toJson<double>(ironMg),
      'fibreG': serializer.toJson<double>(fibreG),
      'vitamins': serializer.toJson<String>(vitamins),
      'defaultPortionG': serializer.toJson<double>(defaultPortionG),
      'satietyScore': serializer.toJson<double>(satietyScore),
      'satietyMinutes': serializer.toJson<int>(satietyMinutes),
      'glycemicProfile': serializer.toJson<String>(glycemicProfile),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FoodItem copyWith(
          {String? id,
          String? name,
          String? imagePath,
          String? imageSource,
          bool? isCustom,
          String? tags,
          double? kcalPer100g,
          double? proteinPer100g,
          double? fatPer100g,
          double? carbsPer100g,
          double? sugarG,
          double? sodiumMg,
          double? calciumMg,
          double? ironMg,
          double? fibreG,
          String? vitamins,
          double? defaultPortionG,
          double? satietyScore,
          int? satietyMinutes,
          String? glycemicProfile,
          DateTime? createdAt}) =>
      FoodItem(
        id: id ?? this.id,
        name: name ?? this.name,
        imagePath: imagePath ?? this.imagePath,
        imageSource: imageSource ?? this.imageSource,
        isCustom: isCustom ?? this.isCustom,
        tags: tags ?? this.tags,
        kcalPer100g: kcalPer100g ?? this.kcalPer100g,
        proteinPer100g: proteinPer100g ?? this.proteinPer100g,
        fatPer100g: fatPer100g ?? this.fatPer100g,
        carbsPer100g: carbsPer100g ?? this.carbsPer100g,
        sugarG: sugarG ?? this.sugarG,
        sodiumMg: sodiumMg ?? this.sodiumMg,
        calciumMg: calciumMg ?? this.calciumMg,
        ironMg: ironMg ?? this.ironMg,
        fibreG: fibreG ?? this.fibreG,
        vitamins: vitamins ?? this.vitamins,
        defaultPortionG: defaultPortionG ?? this.defaultPortionG,
        satietyScore: satietyScore ?? this.satietyScore,
        satietyMinutes: satietyMinutes ?? this.satietyMinutes,
        glycemicProfile: glycemicProfile ?? this.glycemicProfile,
        createdAt: createdAt ?? this.createdAt,
      );
  FoodItem copyWithCompanion(FoodItemsCompanion data) {
    return FoodItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      imageSource:
          data.imageSource.present ? data.imageSource.value : this.imageSource,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      tags: data.tags.present ? data.tags.value : this.tags,
      kcalPer100g:
          data.kcalPer100g.present ? data.kcalPer100g.value : this.kcalPer100g,
      proteinPer100g: data.proteinPer100g.present
          ? data.proteinPer100g.value
          : this.proteinPer100g,
      fatPer100g:
          data.fatPer100g.present ? data.fatPer100g.value : this.fatPer100g,
      carbsPer100g: data.carbsPer100g.present
          ? data.carbsPer100g.value
          : this.carbsPer100g,
      sugarG: data.sugarG.present ? data.sugarG.value : this.sugarG,
      sodiumMg: data.sodiumMg.present ? data.sodiumMg.value : this.sodiumMg,
      calciumMg: data.calciumMg.present ? data.calciumMg.value : this.calciumMg,
      ironMg: data.ironMg.present ? data.ironMg.value : this.ironMg,
      fibreG: data.fibreG.present ? data.fibreG.value : this.fibreG,
      vitamins: data.vitamins.present ? data.vitamins.value : this.vitamins,
      defaultPortionG: data.defaultPortionG.present
          ? data.defaultPortionG.value
          : this.defaultPortionG,
      satietyScore: data.satietyScore.present
          ? data.satietyScore.value
          : this.satietyScore,
      satietyMinutes: data.satietyMinutes.present
          ? data.satietyMinutes.value
          : this.satietyMinutes,
      glycemicProfile: data.glycemicProfile.present
          ? data.glycemicProfile.value
          : this.glycemicProfile,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imagePath: $imagePath, ')
          ..write('imageSource: $imageSource, ')
          ..write('isCustom: $isCustom, ')
          ..write('tags: $tags, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('sugarG: $sugarG, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('calciumMg: $calciumMg, ')
          ..write('ironMg: $ironMg, ')
          ..write('fibreG: $fibreG, ')
          ..write('vitamins: $vitamins, ')
          ..write('defaultPortionG: $defaultPortionG, ')
          ..write('satietyScore: $satietyScore, ')
          ..write('satietyMinutes: $satietyMinutes, ')
          ..write('glycemicProfile: $glycemicProfile, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        name,
        imagePath,
        imageSource,
        isCustom,
        tags,
        kcalPer100g,
        proteinPer100g,
        fatPer100g,
        carbsPer100g,
        sugarG,
        sodiumMg,
        calciumMg,
        ironMg,
        fibreG,
        vitamins,
        defaultPortionG,
        satietyScore,
        satietyMinutes,
        glycemicProfile,
        createdAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.imagePath == this.imagePath &&
          other.imageSource == this.imageSource &&
          other.isCustom == this.isCustom &&
          other.tags == this.tags &&
          other.kcalPer100g == this.kcalPer100g &&
          other.proteinPer100g == this.proteinPer100g &&
          other.fatPer100g == this.fatPer100g &&
          other.carbsPer100g == this.carbsPer100g &&
          other.sugarG == this.sugarG &&
          other.sodiumMg == this.sodiumMg &&
          other.calciumMg == this.calciumMg &&
          other.ironMg == this.ironMg &&
          other.fibreG == this.fibreG &&
          other.vitamins == this.vitamins &&
          other.defaultPortionG == this.defaultPortionG &&
          other.satietyScore == this.satietyScore &&
          other.satietyMinutes == this.satietyMinutes &&
          other.glycemicProfile == this.glycemicProfile &&
          other.createdAt == this.createdAt);
}

class FoodItemsCompanion extends UpdateCompanion<FoodItem> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> imagePath;
  final Value<String> imageSource;
  final Value<bool> isCustom;
  final Value<String> tags;
  final Value<double> kcalPer100g;
  final Value<double> proteinPer100g;
  final Value<double> fatPer100g;
  final Value<double> carbsPer100g;
  final Value<double> sugarG;
  final Value<double> sodiumMg;
  final Value<double> calciumMg;
  final Value<double> ironMg;
  final Value<double> fibreG;
  final Value<String> vitamins;
  final Value<double> defaultPortionG;
  final Value<double> satietyScore;
  final Value<int> satietyMinutes;
  final Value<String> glycemicProfile;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FoodItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.imageSource = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.tags = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.carbsPer100g = const Value.absent(),
    this.sugarG = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.calciumMg = const Value.absent(),
    this.ironMg = const Value.absent(),
    this.fibreG = const Value.absent(),
    this.vitamins = const Value.absent(),
    this.defaultPortionG = const Value.absent(),
    this.satietyScore = const Value.absent(),
    this.satietyMinutes = const Value.absent(),
    this.glycemicProfile = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodItemsCompanion.insert({
    required String id,
    required String name,
    required String imagePath,
    required String imageSource,
    this.isCustom = const Value.absent(),
    required String tags,
    required double kcalPer100g,
    required double proteinPer100g,
    required double fatPer100g,
    required double carbsPer100g,
    this.sugarG = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.calciumMg = const Value.absent(),
    this.ironMg = const Value.absent(),
    this.fibreG = const Value.absent(),
    this.vitamins = const Value.absent(),
    this.defaultPortionG = const Value.absent(),
    this.satietyScore = const Value.absent(),
    this.satietyMinutes = const Value.absent(),
    this.glycemicProfile = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        imagePath = Value(imagePath),
        imageSource = Value(imageSource),
        tags = Value(tags),
        kcalPer100g = Value(kcalPer100g),
        proteinPer100g = Value(proteinPer100g),
        fatPer100g = Value(fatPer100g),
        carbsPer100g = Value(carbsPer100g),
        createdAt = Value(createdAt);
  static Insertable<FoodItem> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? imagePath,
    Expression<String>? imageSource,
    Expression<bool>? isCustom,
    Expression<String>? tags,
    Expression<double>? kcalPer100g,
    Expression<double>? proteinPer100g,
    Expression<double>? fatPer100g,
    Expression<double>? carbsPer100g,
    Expression<double>? sugarG,
    Expression<double>? sodiumMg,
    Expression<double>? calciumMg,
    Expression<double>? ironMg,
    Expression<double>? fibreG,
    Expression<String>? vitamins,
    Expression<double>? defaultPortionG,
    Expression<double>? satietyScore,
    Expression<int>? satietyMinutes,
    Expression<String>? glycemicProfile,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (imagePath != null) 'image_path': imagePath,
      if (imageSource != null) 'image_source': imageSource,
      if (isCustom != null) 'is_custom': isCustom,
      if (tags != null) 'tags': tags,
      if (kcalPer100g != null) 'kcal_per100g': kcalPer100g,
      if (proteinPer100g != null) 'protein_per100g': proteinPer100g,
      if (fatPer100g != null) 'fat_per100g': fatPer100g,
      if (carbsPer100g != null) 'carbs_per100g': carbsPer100g,
      if (sugarG != null) 'sugar_g': sugarG,
      if (sodiumMg != null) 'sodium_mg': sodiumMg,
      if (calciumMg != null) 'calcium_mg': calciumMg,
      if (ironMg != null) 'iron_mg': ironMg,
      if (fibreG != null) 'fibre_g': fibreG,
      if (vitamins != null) 'vitamins': vitamins,
      if (defaultPortionG != null) 'default_portion_g': defaultPortionG,
      if (satietyScore != null) 'satiety_score': satietyScore,
      if (satietyMinutes != null) 'satiety_minutes': satietyMinutes,
      if (glycemicProfile != null) 'glycemic_profile': glycemicProfile,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? imagePath,
      Value<String>? imageSource,
      Value<bool>? isCustom,
      Value<String>? tags,
      Value<double>? kcalPer100g,
      Value<double>? proteinPer100g,
      Value<double>? fatPer100g,
      Value<double>? carbsPer100g,
      Value<double>? sugarG,
      Value<double>? sodiumMg,
      Value<double>? calciumMg,
      Value<double>? ironMg,
      Value<double>? fibreG,
      Value<String>? vitamins,
      Value<double>? defaultPortionG,
      Value<double>? satietyScore,
      Value<int>? satietyMinutes,
      Value<String>? glycemicProfile,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return FoodItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      imageSource: imageSource ?? this.imageSource,
      isCustom: isCustom ?? this.isCustom,
      tags: tags ?? this.tags,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      carbsPer100g: carbsPer100g ?? this.carbsPer100g,
      sugarG: sugarG ?? this.sugarG,
      sodiumMg: sodiumMg ?? this.sodiumMg,
      calciumMg: calciumMg ?? this.calciumMg,
      ironMg: ironMg ?? this.ironMg,
      fibreG: fibreG ?? this.fibreG,
      vitamins: vitamins ?? this.vitamins,
      defaultPortionG: defaultPortionG ?? this.defaultPortionG,
      satietyScore: satietyScore ?? this.satietyScore,
      satietyMinutes: satietyMinutes ?? this.satietyMinutes,
      glycemicProfile: glycemicProfile ?? this.glycemicProfile,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (imageSource.present) {
      map['image_source'] = Variable<String>(imageSource.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (kcalPer100g.present) {
      map['kcal_per100g'] = Variable<double>(kcalPer100g.value);
    }
    if (proteinPer100g.present) {
      map['protein_per100g'] = Variable<double>(proteinPer100g.value);
    }
    if (fatPer100g.present) {
      map['fat_per100g'] = Variable<double>(fatPer100g.value);
    }
    if (carbsPer100g.present) {
      map['carbs_per100g'] = Variable<double>(carbsPer100g.value);
    }
    if (sugarG.present) {
      map['sugar_g'] = Variable<double>(sugarG.value);
    }
    if (sodiumMg.present) {
      map['sodium_mg'] = Variable<double>(sodiumMg.value);
    }
    if (calciumMg.present) {
      map['calcium_mg'] = Variable<double>(calciumMg.value);
    }
    if (ironMg.present) {
      map['iron_mg'] = Variable<double>(ironMg.value);
    }
    if (fibreG.present) {
      map['fibre_g'] = Variable<double>(fibreG.value);
    }
    if (vitamins.present) {
      map['vitamins'] = Variable<String>(vitamins.value);
    }
    if (defaultPortionG.present) {
      map['default_portion_g'] = Variable<double>(defaultPortionG.value);
    }
    if (satietyScore.present) {
      map['satiety_score'] = Variable<double>(satietyScore.value);
    }
    if (satietyMinutes.present) {
      map['satiety_minutes'] = Variable<int>(satietyMinutes.value);
    }
    if (glycemicProfile.present) {
      map['glycemic_profile'] = Variable<String>(glycemicProfile.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imagePath: $imagePath, ')
          ..write('imageSource: $imageSource, ')
          ..write('isCustom: $isCustom, ')
          ..write('tags: $tags, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('sugarG: $sugarG, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('calciumMg: $calciumMg, ')
          ..write('ironMg: $ironMg, ')
          ..write('fibreG: $fibreG, ')
          ..write('vitamins: $vitamins, ')
          ..write('defaultPortionG: $defaultPortionG, ')
          ..write('satietyScore: $satietyScore, ')
          ..write('satietyMinutes: $satietyMinutes, ')
          ..write('glycemicProfile: $glycemicProfile, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LogEntriesTable extends LogEntries
    with TableInfo<$LogEntriesTable, LogEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _foodItemIdMeta =
      const VerificationMeta('foodItemId');
  @override
  late final GeneratedColumn<String> foodItemId = GeneratedColumn<String>(
      'food_item_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES food_items (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
      'date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mealTypeMeta =
      const VerificationMeta('mealType');
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
      'meal_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _portionGramsMeta =
      const VerificationMeta('portionGrams');
  @override
  late final GeneratedColumn<double> portionGrams = GeneratedColumn<double>(
      'portion_grams', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _loggedAtMeta =
      const VerificationMeta('loggedAt');
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
      'logged_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, foodItemId, date, mealType, portionGrams, loggedAt, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_entries';
  @override
  VerificationContext validateIntegrity(Insertable<LogEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('food_item_id')) {
      context.handle(
          _foodItemIdMeta,
          foodItemId.isAcceptableOrUnknown(
              data['food_item_id']!, _foodItemIdMeta));
    } else if (isInserting) {
      context.missing(_foodItemIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(_mealTypeMeta,
          mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta));
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('portion_grams')) {
      context.handle(
          _portionGramsMeta,
          portionGrams.isAcceptableOrUnknown(
              data['portion_grams']!, _portionGramsMeta));
    } else if (isInserting) {
      context.missing(_portionGramsMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(_loggedAtMeta,
          loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta));
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      foodItemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}food_item_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date'])!,
      mealType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meal_type'])!,
      portionGrams: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}portion_grams'])!,
      loggedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}logged_at'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $LogEntriesTable createAlias(String alias) {
    return $LogEntriesTable(attachedDatabase, alias);
  }
}

class LogEntry extends DataClass implements Insertable<LogEntry> {
  final String id;
  final String foodItemId;
  final String date;
  final String mealType;
  final double portionGrams;
  final DateTime loggedAt;
  final int sortOrder;
  const LogEntry(
      {required this.id,
      required this.foodItemId,
      required this.date,
      required this.mealType,
      required this.portionGrams,
      required this.loggedAt,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['food_item_id'] = Variable<String>(foodItemId);
    map['date'] = Variable<String>(date);
    map['meal_type'] = Variable<String>(mealType);
    map['portion_grams'] = Variable<double>(portionGrams);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  LogEntriesCompanion toCompanion(bool nullToAbsent) {
    return LogEntriesCompanion(
      id: Value(id),
      foodItemId: Value(foodItemId),
      date: Value(date),
      mealType: Value(mealType),
      portionGrams: Value(portionGrams),
      loggedAt: Value(loggedAt),
      sortOrder: Value(sortOrder),
    );
  }

  factory LogEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogEntry(
      id: serializer.fromJson<String>(json['id']),
      foodItemId: serializer.fromJson<String>(json['foodItemId']),
      date: serializer.fromJson<String>(json['date']),
      mealType: serializer.fromJson<String>(json['mealType']),
      portionGrams: serializer.fromJson<double>(json['portionGrams']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'foodItemId': serializer.toJson<String>(foodItemId),
      'date': serializer.toJson<String>(date),
      'mealType': serializer.toJson<String>(mealType),
      'portionGrams': serializer.toJson<double>(portionGrams),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  LogEntry copyWith(
          {String? id,
          String? foodItemId,
          String? date,
          String? mealType,
          double? portionGrams,
          DateTime? loggedAt,
          int? sortOrder}) =>
      LogEntry(
        id: id ?? this.id,
        foodItemId: foodItemId ?? this.foodItemId,
        date: date ?? this.date,
        mealType: mealType ?? this.mealType,
        portionGrams: portionGrams ?? this.portionGrams,
        loggedAt: loggedAt ?? this.loggedAt,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  LogEntry copyWithCompanion(LogEntriesCompanion data) {
    return LogEntry(
      id: data.id.present ? data.id.value : this.id,
      foodItemId:
          data.foodItemId.present ? data.foodItemId.value : this.foodItemId,
      date: data.date.present ? data.date.value : this.date,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      portionGrams: data.portionGrams.present
          ? data.portionGrams.value
          : this.portionGrams,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogEntry(')
          ..write('id: $id, ')
          ..write('foodItemId: $foodItemId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('portionGrams: $portionGrams, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, foodItemId, date, mealType, portionGrams, loggedAt, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogEntry &&
          other.id == this.id &&
          other.foodItemId == this.foodItemId &&
          other.date == this.date &&
          other.mealType == this.mealType &&
          other.portionGrams == this.portionGrams &&
          other.loggedAt == this.loggedAt &&
          other.sortOrder == this.sortOrder);
}

class LogEntriesCompanion extends UpdateCompanion<LogEntry> {
  final Value<String> id;
  final Value<String> foodItemId;
  final Value<String> date;
  final Value<String> mealType;
  final Value<double> portionGrams;
  final Value<DateTime> loggedAt;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const LogEntriesCompanion({
    this.id = const Value.absent(),
    this.foodItemId = const Value.absent(),
    this.date = const Value.absent(),
    this.mealType = const Value.absent(),
    this.portionGrams = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LogEntriesCompanion.insert({
    required String id,
    required String foodItemId,
    required String date,
    required String mealType,
    required double portionGrams,
    required DateTime loggedAt,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        foodItemId = Value(foodItemId),
        date = Value(date),
        mealType = Value(mealType),
        portionGrams = Value(portionGrams),
        loggedAt = Value(loggedAt);
  static Insertable<LogEntry> custom({
    Expression<String>? id,
    Expression<String>? foodItemId,
    Expression<String>? date,
    Expression<String>? mealType,
    Expression<double>? portionGrams,
    Expression<DateTime>? loggedAt,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodItemId != null) 'food_item_id': foodItemId,
      if (date != null) 'date': date,
      if (mealType != null) 'meal_type': mealType,
      if (portionGrams != null) 'portion_grams': portionGrams,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LogEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? foodItemId,
      Value<String>? date,
      Value<String>? mealType,
      Value<double>? portionGrams,
      Value<DateTime>? loggedAt,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return LogEntriesCompanion(
      id: id ?? this.id,
      foodItemId: foodItemId ?? this.foodItemId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      portionGrams: portionGrams ?? this.portionGrams,
      loggedAt: loggedAt ?? this.loggedAt,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (foodItemId.present) {
      map['food_item_id'] = Variable<String>(foodItemId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (portionGrams.present) {
      map['portion_grams'] = Variable<double>(portionGrams.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('foodItemId: $foodItemId, ')
          ..write('date: $date, ')
          ..write('mealType: $mealType, ')
          ..write('portionGrams: $portionGrams, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(Insertable<AppMetaData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory AppMetaData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaData copyWith({String? key, String? value}) => AppMetaData(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return AppMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodItemsTable foodItems = $FoodItemsTable(this);
  late final $LogEntriesTable logEntries = $LogEntriesTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [foodItems, logEntries, appMeta];
}

typedef $$FoodItemsTableCreateCompanionBuilder = FoodItemsCompanion Function({
  required String id,
  required String name,
  required String imagePath,
  required String imageSource,
  Value<bool> isCustom,
  required String tags,
  required double kcalPer100g,
  required double proteinPer100g,
  required double fatPer100g,
  required double carbsPer100g,
  Value<double> sugarG,
  Value<double> sodiumMg,
  Value<double> calciumMg,
  Value<double> ironMg,
  Value<double> fibreG,
  Value<String> vitamins,
  Value<double> defaultPortionG,
  Value<double> satietyScore,
  Value<int> satietyMinutes,
  Value<String> glycemicProfile,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$FoodItemsTableUpdateCompanionBuilder = FoodItemsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> imagePath,
  Value<String> imageSource,
  Value<bool> isCustom,
  Value<String> tags,
  Value<double> kcalPer100g,
  Value<double> proteinPer100g,
  Value<double> fatPer100g,
  Value<double> carbsPer100g,
  Value<double> sugarG,
  Value<double> sodiumMg,
  Value<double> calciumMg,
  Value<double> ironMg,
  Value<double> fibreG,
  Value<String> vitamins,
  Value<double> defaultPortionG,
  Value<double> satietyScore,
  Value<int> satietyMinutes,
  Value<String> glycemicProfile,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$FoodItemsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItem> {
  $$FoodItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LogEntriesTable, List<LogEntry>>
      _logEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.logEntries,
          aliasName:
              $_aliasNameGenerator(db.foodItems.id, db.logEntries.foodItemId));

  $$LogEntriesTableProcessedTableManager get logEntriesRefs {
    final manager = $$LogEntriesTableTableManager($_db, $_db.logEntries)
        .filter((f) => f.foodItemId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_logEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FoodItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageSource => $composableBuilder(
      column: $table.imageSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tags => $composableBuilder(
      column: $table.tags, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get proteinPer100g => $composableBuilder(
      column: $table.proteinPer100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fatPer100g => $composableBuilder(
      column: $table.fatPer100g, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get carbsPer100g => $composableBuilder(
      column: $table.carbsPer100g, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sugarG => $composableBuilder(
      column: $table.sugarG, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sodiumMg => $composableBuilder(
      column: $table.sodiumMg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get calciumMg => $composableBuilder(
      column: $table.calciumMg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ironMg => $composableBuilder(
      column: $table.ironMg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fibreG => $composableBuilder(
      column: $table.fibreG, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vitamins => $composableBuilder(
      column: $table.vitamins, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get defaultPortionG => $composableBuilder(
      column: $table.defaultPortionG,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get satietyScore => $composableBuilder(
      column: $table.satietyScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get satietyMinutes => $composableBuilder(
      column: $table.satietyMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get glycemicProfile => $composableBuilder(
      column: $table.glycemicProfile,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> logEntriesRefs(
      Expression<bool> Function($$LogEntriesTableFilterComposer f) f) {
    final $$LogEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.logEntries,
        getReferencedColumn: (t) => t.foodItemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LogEntriesTableFilterComposer(
              $db: $db,
              $table: $db.logEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageSource => $composableBuilder(
      column: $table.imageSource, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tags => $composableBuilder(
      column: $table.tags, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get proteinPer100g => $composableBuilder(
      column: $table.proteinPer100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fatPer100g => $composableBuilder(
      column: $table.fatPer100g, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get carbsPer100g => $composableBuilder(
      column: $table.carbsPer100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sugarG => $composableBuilder(
      column: $table.sugarG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sodiumMg => $composableBuilder(
      column: $table.sodiumMg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get calciumMg => $composableBuilder(
      column: $table.calciumMg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ironMg => $composableBuilder(
      column: $table.ironMg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fibreG => $composableBuilder(
      column: $table.fibreG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vitamins => $composableBuilder(
      column: $table.vitamins, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get defaultPortionG => $composableBuilder(
      column: $table.defaultPortionG,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get satietyScore => $composableBuilder(
      column: $table.satietyScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get satietyMinutes => $composableBuilder(
      column: $table.satietyMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get glycemicProfile => $composableBuilder(
      column: $table.glycemicProfile,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FoodItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get imageSource => $composableBuilder(
      column: $table.imageSource, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<double> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => column);

  GeneratedColumn<double> get proteinPer100g => $composableBuilder(
      column: $table.proteinPer100g, builder: (column) => column);

  GeneratedColumn<double> get fatPer100g => $composableBuilder(
      column: $table.fatPer100g, builder: (column) => column);

  GeneratedColumn<double> get carbsPer100g => $composableBuilder(
      column: $table.carbsPer100g, builder: (column) => column);

  GeneratedColumn<double> get sugarG =>
      $composableBuilder(column: $table.sugarG, builder: (column) => column);

  GeneratedColumn<double> get sodiumMg =>
      $composableBuilder(column: $table.sodiumMg, builder: (column) => column);

  GeneratedColumn<double> get calciumMg =>
      $composableBuilder(column: $table.calciumMg, builder: (column) => column);

  GeneratedColumn<double> get ironMg =>
      $composableBuilder(column: $table.ironMg, builder: (column) => column);

  GeneratedColumn<double> get fibreG =>
      $composableBuilder(column: $table.fibreG, builder: (column) => column);

  GeneratedColumn<String> get vitamins =>
      $composableBuilder(column: $table.vitamins, builder: (column) => column);

  GeneratedColumn<double> get defaultPortionG => $composableBuilder(
      column: $table.defaultPortionG, builder: (column) => column);

  GeneratedColumn<double> get satietyScore => $composableBuilder(
      column: $table.satietyScore, builder: (column) => column);

  GeneratedColumn<int> get satietyMinutes => $composableBuilder(
      column: $table.satietyMinutes, builder: (column) => column);

  GeneratedColumn<String> get glycemicProfile => $composableBuilder(
      column: $table.glycemicProfile, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> logEntriesRefs<T extends Object>(
      Expression<T> Function($$LogEntriesTableAnnotationComposer a) f) {
    final $$LogEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.logEntries,
        getReferencedColumn: (t) => t.foodItemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LogEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.logEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodItemsTable,
    FoodItem,
    $$FoodItemsTableFilterComposer,
    $$FoodItemsTableOrderingComposer,
    $$FoodItemsTableAnnotationComposer,
    $$FoodItemsTableCreateCompanionBuilder,
    $$FoodItemsTableUpdateCompanionBuilder,
    (FoodItem, $$FoodItemsTableReferences),
    FoodItem,
    PrefetchHooks Function({bool logEntriesRefs})> {
  $$FoodItemsTableTableManager(_$AppDatabase db, $FoodItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> imagePath = const Value.absent(),
            Value<String> imageSource = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<String> tags = const Value.absent(),
            Value<double> kcalPer100g = const Value.absent(),
            Value<double> proteinPer100g = const Value.absent(),
            Value<double> fatPer100g = const Value.absent(),
            Value<double> carbsPer100g = const Value.absent(),
            Value<double> sugarG = const Value.absent(),
            Value<double> sodiumMg = const Value.absent(),
            Value<double> calciumMg = const Value.absent(),
            Value<double> ironMg = const Value.absent(),
            Value<double> fibreG = const Value.absent(),
            Value<String> vitamins = const Value.absent(),
            Value<double> defaultPortionG = const Value.absent(),
            Value<double> satietyScore = const Value.absent(),
            Value<int> satietyMinutes = const Value.absent(),
            Value<String> glycemicProfile = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FoodItemsCompanion(
            id: id,
            name: name,
            imagePath: imagePath,
            imageSource: imageSource,
            isCustom: isCustom,
            tags: tags,
            kcalPer100g: kcalPer100g,
            proteinPer100g: proteinPer100g,
            fatPer100g: fatPer100g,
            carbsPer100g: carbsPer100g,
            sugarG: sugarG,
            sodiumMg: sodiumMg,
            calciumMg: calciumMg,
            ironMg: ironMg,
            fibreG: fibreG,
            vitamins: vitamins,
            defaultPortionG: defaultPortionG,
            satietyScore: satietyScore,
            satietyMinutes: satietyMinutes,
            glycemicProfile: glycemicProfile,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String imagePath,
            required String imageSource,
            Value<bool> isCustom = const Value.absent(),
            required String tags,
            required double kcalPer100g,
            required double proteinPer100g,
            required double fatPer100g,
            required double carbsPer100g,
            Value<double> sugarG = const Value.absent(),
            Value<double> sodiumMg = const Value.absent(),
            Value<double> calciumMg = const Value.absent(),
            Value<double> ironMg = const Value.absent(),
            Value<double> fibreG = const Value.absent(),
            Value<String> vitamins = const Value.absent(),
            Value<double> defaultPortionG = const Value.absent(),
            Value<double> satietyScore = const Value.absent(),
            Value<int> satietyMinutes = const Value.absent(),
            Value<String> glycemicProfile = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FoodItemsCompanion.insert(
            id: id,
            name: name,
            imagePath: imagePath,
            imageSource: imageSource,
            isCustom: isCustom,
            tags: tags,
            kcalPer100g: kcalPer100g,
            proteinPer100g: proteinPer100g,
            fatPer100g: fatPer100g,
            carbsPer100g: carbsPer100g,
            sugarG: sugarG,
            sodiumMg: sodiumMg,
            calciumMg: calciumMg,
            ironMg: ironMg,
            fibreG: fibreG,
            vitamins: vitamins,
            defaultPortionG: defaultPortionG,
            satietyScore: satietyScore,
            satietyMinutes: satietyMinutes,
            glycemicProfile: glycemicProfile,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({logEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (logEntriesRefs) db.logEntries],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (logEntriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$FoodItemsTableReferences._logEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodItemsTableReferences(db, table, p0)
                                .logEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.foodItemId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FoodItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoodItemsTable,
    FoodItem,
    $$FoodItemsTableFilterComposer,
    $$FoodItemsTableOrderingComposer,
    $$FoodItemsTableAnnotationComposer,
    $$FoodItemsTableCreateCompanionBuilder,
    $$FoodItemsTableUpdateCompanionBuilder,
    (FoodItem, $$FoodItemsTableReferences),
    FoodItem,
    PrefetchHooks Function({bool logEntriesRefs})>;
typedef $$LogEntriesTableCreateCompanionBuilder = LogEntriesCompanion Function({
  required String id,
  required String foodItemId,
  required String date,
  required String mealType,
  required double portionGrams,
  required DateTime loggedAt,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$LogEntriesTableUpdateCompanionBuilder = LogEntriesCompanion Function({
  Value<String> id,
  Value<String> foodItemId,
  Value<String> date,
  Value<String> mealType,
  Value<double> portionGrams,
  Value<DateTime> loggedAt,
  Value<int> sortOrder,
  Value<int> rowid,
});

final class $$LogEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $LogEntriesTable, LogEntry> {
  $$LogEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodItemsTable _foodItemIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias(
          $_aliasNameGenerator(db.logEntries.foodItemId, db.foodItems.id));

  $$FoodItemsTableProcessedTableManager get foodItemId {
    final manager = $$FoodItemsTableTableManager($_db, $_db.foodItems)
        .filter((f) => f.id($_item.foodItemId));
    final item = $_typedResult.readTableOrNull(_foodItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LogEntriesTable> {
  $$LogEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get portionGrams => $composableBuilder(
      column: $table.portionGrams, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$FoodItemsTableFilterComposer get foodItemId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodItemId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableFilterComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LogEntriesTable> {
  $$LogEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get portionGrams => $composableBuilder(
      column: $table.portionGrams,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$FoodItemsTableOrderingComposer get foodItemId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodItemId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableOrderingComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogEntriesTable> {
  $$LogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<double> get portionGrams => $composableBuilder(
      column: $table.portionGrams, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$FoodItemsTableAnnotationComposer get foodItemId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodItemId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LogEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LogEntriesTable,
    LogEntry,
    $$LogEntriesTableFilterComposer,
    $$LogEntriesTableOrderingComposer,
    $$LogEntriesTableAnnotationComposer,
    $$LogEntriesTableCreateCompanionBuilder,
    $$LogEntriesTableUpdateCompanionBuilder,
    (LogEntry, $$LogEntriesTableReferences),
    LogEntry,
    PrefetchHooks Function({bool foodItemId})> {
  $$LogEntriesTableTableManager(_$AppDatabase db, $LogEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> foodItemId = const Value.absent(),
            Value<String> date = const Value.absent(),
            Value<String> mealType = const Value.absent(),
            Value<double> portionGrams = const Value.absent(),
            Value<DateTime> loggedAt = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LogEntriesCompanion(
            id: id,
            foodItemId: foodItemId,
            date: date,
            mealType: mealType,
            portionGrams: portionGrams,
            loggedAt: loggedAt,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String foodItemId,
            required String date,
            required String mealType,
            required double portionGrams,
            required DateTime loggedAt,
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LogEntriesCompanion.insert(
            id: id,
            foodItemId: foodItemId,
            date: date,
            mealType: mealType,
            portionGrams: portionGrams,
            loggedAt: loggedAt,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LogEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({foodItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (foodItemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.foodItemId,
                    referencedTable:
                        $$LogEntriesTableReferences._foodItemIdTable(db),
                    referencedColumn:
                        $$LogEntriesTableReferences._foodItemIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$LogEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LogEntriesTable,
    LogEntry,
    $$LogEntriesTableFilterComposer,
    $$LogEntriesTableOrderingComposer,
    $$LogEntriesTableAnnotationComposer,
    $$LogEntriesTableCreateCompanionBuilder,
    $$LogEntriesTableUpdateCompanionBuilder,
    (LogEntry, $$LogEntriesTableReferences),
    LogEntry,
    PrefetchHooks Function({bool foodItemId})>;
typedef $$AppMetaTableCreateCompanionBuilder = AppMetaCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$AppMetaTableUpdateCompanionBuilder = AppMetaCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppMetaTable,
    AppMetaData,
    $$AppMetaTableFilterComposer,
    $$AppMetaTableOrderingComposer,
    $$AppMetaTableAnnotationComposer,
    $$AppMetaTableCreateCompanionBuilder,
    $$AppMetaTableUpdateCompanionBuilder,
    (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
    AppMetaData,
    PrefetchHooks Function()> {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppMetaCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppMetaCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppMetaTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppMetaTable,
    AppMetaData,
    $$AppMetaTableFilterComposer,
    $$AppMetaTableOrderingComposer,
    $$AppMetaTableAnnotationComposer,
    $$AppMetaTableCreateCompanionBuilder,
    $$AppMetaTableUpdateCompanionBuilder,
    (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
    AppMetaData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodItemsTableTableManager get foodItems =>
      $$FoodItemsTableTableManager(_db, _db.foodItems);
  $$LogEntriesTableTableManager get logEntries =>
      $$LogEntriesTableTableManager(_db, _db.logEntries);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
