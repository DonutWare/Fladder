// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_item.dart';

// ignore_for_file: type=lint
class $DatabaseItemsTable extends DatabaseItems
    with TableInfo<$DatabaseItemsTable, DatabaseItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DatabaseItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncingMeta = const VerificationMeta(
    'syncing',
  );
  @override
  late final GeneratedColumn<bool> syncing = GeneratedColumn<bool>(
    'syncing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("syncing" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortNameMeta = const VerificationMeta(
    'sortName',
  );
  @override
  late final GeneratedColumn<String> sortName = GeneratedColumn<String>(
    'sort_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partOfIdMeta = const VerificationMeta(
    'partOfId',
  );
  @override
  late final GeneratedColumn<String> partOfId = GeneratedColumn<String>(
    'part_of_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partNumberMeta = const VerificationMeta(
    'partNumber',
  );
  @override
  late final GeneratedColumn<int> partNumber = GeneratedColumn<int>(
    'part_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalPartsMeta = const VerificationMeta(
    'totalParts',
  );
  @override
  late final GeneratedColumn<int> totalParts = GeneratedColumn<int>(
    'total_parts',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileSizeMeta = const VerificationMeta(
    'fileSize',
  );
  @override
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
    'file_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _videoFileNameMeta = const VerificationMeta(
    'videoFileName',
  );
  @override
  late final GeneratedColumn<String> videoFileName = GeneratedColumn<String>(
    'video_file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trickPlayModelMeta = const VerificationMeta(
    'trickPlayModel',
  );
  @override
  late final GeneratedColumn<String> trickPlayModel = GeneratedColumn<String>(
    'trick_play_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mediaSegmentsMeta = const VerificationMeta(
    'mediaSegments',
  );
  @override
  late final GeneratedColumn<String> mediaSegments = GeneratedColumn<String>(
    'media_segments',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagesMeta = const VerificationMeta('images');
  @override
  late final GeneratedColumn<String> images = GeneratedColumn<String>(
    'images',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chaptersMeta = const VerificationMeta(
    'chapters',
  );
  @override
  late final GeneratedColumn<String> chapters = GeneratedColumn<String>(
    'chapters',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtitlesMeta = const VerificationMeta(
    'subtitles',
  );
  @override
  late final GeneratedColumn<String> subtitles = GeneratedColumn<String>(
    'subtitles',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unSyncedDataMeta = const VerificationMeta(
    'unSyncedData',
  );
  @override
  late final GeneratedColumn<bool> unSyncedData = GeneratedColumn<bool>(
    'un_synced_data',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("un_synced_data" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _userDataMeta = const VerificationMeta(
    'userData',
  );
  @override
  late final GeneratedColumn<String> userData = GeneratedColumn<String>(
    'user_data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    id,
    syncing,
    sortName,
    parentId,
    partOfId,
    partNumber,
    totalParts,
    path,
    fileSize,
    videoFileName,
    trickPlayModel,
    mediaSegments,
    images,
    chapters,
    subtitles,
    unSyncedData,
    userData,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'database_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<DatabaseItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('syncing')) {
      context.handle(
        _syncingMeta,
        syncing.isAcceptableOrUnknown(data['syncing']!, _syncingMeta),
      );
    }
    if (data.containsKey('sort_name')) {
      context.handle(
        _sortNameMeta,
        sortName.isAcceptableOrUnknown(data['sort_name']!, _sortNameMeta),
      );
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('part_of_id')) {
      context.handle(
        _partOfIdMeta,
        partOfId.isAcceptableOrUnknown(data['part_of_id']!, _partOfIdMeta),
      );
    }
    if (data.containsKey('part_number')) {
      context.handle(
        _partNumberMeta,
        partNumber.isAcceptableOrUnknown(data['part_number']!, _partNumberMeta),
      );
    }
    if (data.containsKey('total_parts')) {
      context.handle(
        _totalPartsMeta,
        totalParts.isAcceptableOrUnknown(data['total_parts']!, _totalPartsMeta),
      );
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    }
    if (data.containsKey('file_size')) {
      context.handle(
        _fileSizeMeta,
        fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta),
      );
    }
    if (data.containsKey('video_file_name')) {
      context.handle(
        _videoFileNameMeta,
        videoFileName.isAcceptableOrUnknown(
          data['video_file_name']!,
          _videoFileNameMeta,
        ),
      );
    }
    if (data.containsKey('trick_play_model')) {
      context.handle(
        _trickPlayModelMeta,
        trickPlayModel.isAcceptableOrUnknown(
          data['trick_play_model']!,
          _trickPlayModelMeta,
        ),
      );
    }
    if (data.containsKey('media_segments')) {
      context.handle(
        _mediaSegmentsMeta,
        mediaSegments.isAcceptableOrUnknown(
          data['media_segments']!,
          _mediaSegmentsMeta,
        ),
      );
    }
    if (data.containsKey('images')) {
      context.handle(
        _imagesMeta,
        images.isAcceptableOrUnknown(data['images']!, _imagesMeta),
      );
    }
    if (data.containsKey('chapters')) {
      context.handle(
        _chaptersMeta,
        chapters.isAcceptableOrUnknown(data['chapters']!, _chaptersMeta),
      );
    }
    if (data.containsKey('subtitles')) {
      context.handle(
        _subtitlesMeta,
        subtitles.isAcceptableOrUnknown(data['subtitles']!, _subtitlesMeta),
      );
    }
    if (data.containsKey('un_synced_data')) {
      context.handle(
        _unSyncedDataMeta,
        unSyncedData.isAcceptableOrUnknown(
          data['un_synced_data']!,
          _unSyncedDataMeta,
        ),
      );
    }
    if (data.containsKey('user_data')) {
      context.handle(
        _userDataMeta,
        userData.isAcceptableOrUnknown(data['user_data']!, _userDataMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  DatabaseItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DatabaseItem(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncing: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}syncing'],
      )!,
      sortName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sort_name'],
      ),
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      partOfId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_of_id'],
      ),
      partNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}part_number'],
      ),
      totalParts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_parts'],
      ),
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      ),
      fileSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size'],
      ),
      videoFileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_file_name'],
      ),
      trickPlayModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trick_play_model'],
      ),
      mediaSegments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_segments'],
      ),
      images: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}images'],
      ),
      chapters: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapters'],
      ),
      subtitles: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitles'],
      ),
      unSyncedData: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}un_synced_data'],
      )!,
      userData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_data'],
      ),
    );
  }

  @override
  $DatabaseItemsTable createAlias(String alias) {
    return $DatabaseItemsTable(attachedDatabase, alias);
  }
}

class DatabaseItem extends DataClass implements Insertable<DatabaseItem> {
  final String userId;
  final String id;
  final bool syncing;
  final String? sortName;
  final String? parentId;
  final String? partOfId;
  final int? partNumber;
  final int? totalParts;
  final String? path;
  final int? fileSize;
  final String? videoFileName;
  final String? trickPlayModel;
  final String? mediaSegments;
  final String? images;
  final String? chapters;
  final String? subtitles;
  final bool unSyncedData;
  final String? userData;
  const DatabaseItem({
    required this.userId,
    required this.id,
    required this.syncing,
    this.sortName,
    this.parentId,
    this.partOfId,
    this.partNumber,
    this.totalParts,
    this.path,
    this.fileSize,
    this.videoFileName,
    this.trickPlayModel,
    this.mediaSegments,
    this.images,
    this.chapters,
    this.subtitles,
    required this.unSyncedData,
    this.userData,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['id'] = Variable<String>(id);
    map['syncing'] = Variable<bool>(syncing);
    if (!nullToAbsent || sortName != null) {
      map['sort_name'] = Variable<String>(sortName);
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || partOfId != null) {
      map['part_of_id'] = Variable<String>(partOfId);
    }
    if (!nullToAbsent || partNumber != null) {
      map['part_number'] = Variable<int>(partNumber);
    }
    if (!nullToAbsent || totalParts != null) {
      map['total_parts'] = Variable<int>(totalParts);
    }
    if (!nullToAbsent || path != null) {
      map['path'] = Variable<String>(path);
    }
    if (!nullToAbsent || fileSize != null) {
      map['file_size'] = Variable<int>(fileSize);
    }
    if (!nullToAbsent || videoFileName != null) {
      map['video_file_name'] = Variable<String>(videoFileName);
    }
    if (!nullToAbsent || trickPlayModel != null) {
      map['trick_play_model'] = Variable<String>(trickPlayModel);
    }
    if (!nullToAbsent || mediaSegments != null) {
      map['media_segments'] = Variable<String>(mediaSegments);
    }
    if (!nullToAbsent || images != null) {
      map['images'] = Variable<String>(images);
    }
    if (!nullToAbsent || chapters != null) {
      map['chapters'] = Variable<String>(chapters);
    }
    if (!nullToAbsent || subtitles != null) {
      map['subtitles'] = Variable<String>(subtitles);
    }
    map['un_synced_data'] = Variable<bool>(unSyncedData);
    if (!nullToAbsent || userData != null) {
      map['user_data'] = Variable<String>(userData);
    }
    return map;
  }

  DatabaseItemsCompanion toCompanion(bool nullToAbsent) {
    return DatabaseItemsCompanion(
      userId: Value(userId),
      id: Value(id),
      syncing: Value(syncing),
      sortName: sortName == null && nullToAbsent
          ? const Value.absent()
          : Value(sortName),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      partOfId: partOfId == null && nullToAbsent
          ? const Value.absent()
          : Value(partOfId),
      partNumber: partNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(partNumber),
      totalParts: totalParts == null && nullToAbsent
          ? const Value.absent()
          : Value(totalParts),
      path: path == null && nullToAbsent ? const Value.absent() : Value(path),
      fileSize: fileSize == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSize),
      videoFileName: videoFileName == null && nullToAbsent
          ? const Value.absent()
          : Value(videoFileName),
      trickPlayModel: trickPlayModel == null && nullToAbsent
          ? const Value.absent()
          : Value(trickPlayModel),
      mediaSegments: mediaSegments == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaSegments),
      images: images == null && nullToAbsent
          ? const Value.absent()
          : Value(images),
      chapters: chapters == null && nullToAbsent
          ? const Value.absent()
          : Value(chapters),
      subtitles: subtitles == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitles),
      unSyncedData: Value(unSyncedData),
      userData: userData == null && nullToAbsent
          ? const Value.absent()
          : Value(userData),
    );
  }

  factory DatabaseItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DatabaseItem(
      userId: serializer.fromJson<String>(json['userId']),
      id: serializer.fromJson<String>(json['id']),
      syncing: serializer.fromJson<bool>(json['syncing']),
      sortName: serializer.fromJson<String?>(json['sortName']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      partOfId: serializer.fromJson<String?>(json['partOfId']),
      partNumber: serializer.fromJson<int?>(json['partNumber']),
      totalParts: serializer.fromJson<int?>(json['totalParts']),
      path: serializer.fromJson<String?>(json['path']),
      fileSize: serializer.fromJson<int?>(json['fileSize']),
      videoFileName: serializer.fromJson<String?>(json['videoFileName']),
      trickPlayModel: serializer.fromJson<String?>(json['trickPlayModel']),
      mediaSegments: serializer.fromJson<String?>(json['mediaSegments']),
      images: serializer.fromJson<String?>(json['images']),
      chapters: serializer.fromJson<String?>(json['chapters']),
      subtitles: serializer.fromJson<String?>(json['subtitles']),
      unSyncedData: serializer.fromJson<bool>(json['unSyncedData']),
      userData: serializer.fromJson<String?>(json['userData']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'id': serializer.toJson<String>(id),
      'syncing': serializer.toJson<bool>(syncing),
      'sortName': serializer.toJson<String?>(sortName),
      'parentId': serializer.toJson<String?>(parentId),
      'partOfId': serializer.toJson<String?>(partOfId),
      'partNumber': serializer.toJson<int?>(partNumber),
      'totalParts': serializer.toJson<int?>(totalParts),
      'path': serializer.toJson<String?>(path),
      'fileSize': serializer.toJson<int?>(fileSize),
      'videoFileName': serializer.toJson<String?>(videoFileName),
      'trickPlayModel': serializer.toJson<String?>(trickPlayModel),
      'mediaSegments': serializer.toJson<String?>(mediaSegments),
      'images': serializer.toJson<String?>(images),
      'chapters': serializer.toJson<String?>(chapters),
      'subtitles': serializer.toJson<String?>(subtitles),
      'unSyncedData': serializer.toJson<bool>(unSyncedData),
      'userData': serializer.toJson<String?>(userData),
    };
  }

  DatabaseItem copyWith({
    String? userId,
    String? id,
    bool? syncing,
    Value<String?> sortName = const Value.absent(),
    Value<String?> parentId = const Value.absent(),
    Value<String?> partOfId = const Value.absent(),
    Value<int?> partNumber = const Value.absent(),
    Value<int?> totalParts = const Value.absent(),
    Value<String?> path = const Value.absent(),
    Value<int?> fileSize = const Value.absent(),
    Value<String?> videoFileName = const Value.absent(),
    Value<String?> trickPlayModel = const Value.absent(),
    Value<String?> mediaSegments = const Value.absent(),
    Value<String?> images = const Value.absent(),
    Value<String?> chapters = const Value.absent(),
    Value<String?> subtitles = const Value.absent(),
    bool? unSyncedData,
    Value<String?> userData = const Value.absent(),
  }) => DatabaseItem(
    userId: userId ?? this.userId,
    id: id ?? this.id,
    syncing: syncing ?? this.syncing,
    sortName: sortName.present ? sortName.value : this.sortName,
    parentId: parentId.present ? parentId.value : this.parentId,
    partOfId: partOfId.present ? partOfId.value : this.partOfId,
    partNumber: partNumber.present ? partNumber.value : this.partNumber,
    totalParts: totalParts.present ? totalParts.value : this.totalParts,
    path: path.present ? path.value : this.path,
    fileSize: fileSize.present ? fileSize.value : this.fileSize,
    videoFileName: videoFileName.present
        ? videoFileName.value
        : this.videoFileName,
    trickPlayModel: trickPlayModel.present
        ? trickPlayModel.value
        : this.trickPlayModel,
    mediaSegments: mediaSegments.present
        ? mediaSegments.value
        : this.mediaSegments,
    images: images.present ? images.value : this.images,
    chapters: chapters.present ? chapters.value : this.chapters,
    subtitles: subtitles.present ? subtitles.value : this.subtitles,
    unSyncedData: unSyncedData ?? this.unSyncedData,
    userData: userData.present ? userData.value : this.userData,
  );
  DatabaseItem copyWithCompanion(DatabaseItemsCompanion data) {
    return DatabaseItem(
      userId: data.userId.present ? data.userId.value : this.userId,
      id: data.id.present ? data.id.value : this.id,
      syncing: data.syncing.present ? data.syncing.value : this.syncing,
      sortName: data.sortName.present ? data.sortName.value : this.sortName,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      partOfId: data.partOfId.present ? data.partOfId.value : this.partOfId,
      partNumber: data.partNumber.present
          ? data.partNumber.value
          : this.partNumber,
      totalParts: data.totalParts.present
          ? data.totalParts.value
          : this.totalParts,
      path: data.path.present ? data.path.value : this.path,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      videoFileName: data.videoFileName.present
          ? data.videoFileName.value
          : this.videoFileName,
      trickPlayModel: data.trickPlayModel.present
          ? data.trickPlayModel.value
          : this.trickPlayModel,
      mediaSegments: data.mediaSegments.present
          ? data.mediaSegments.value
          : this.mediaSegments,
      images: data.images.present ? data.images.value : this.images,
      chapters: data.chapters.present ? data.chapters.value : this.chapters,
      subtitles: data.subtitles.present ? data.subtitles.value : this.subtitles,
      unSyncedData: data.unSyncedData.present
          ? data.unSyncedData.value
          : this.unSyncedData,
      userData: data.userData.present ? data.userData.value : this.userData,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DatabaseItem(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('syncing: $syncing, ')
          ..write('sortName: $sortName, ')
          ..write('parentId: $parentId, ')
          ..write('partOfId: $partOfId, ')
          ..write('partNumber: $partNumber, ')
          ..write('totalParts: $totalParts, ')
          ..write('path: $path, ')
          ..write('fileSize: $fileSize, ')
          ..write('videoFileName: $videoFileName, ')
          ..write('trickPlayModel: $trickPlayModel, ')
          ..write('mediaSegments: $mediaSegments, ')
          ..write('images: $images, ')
          ..write('chapters: $chapters, ')
          ..write('subtitles: $subtitles, ')
          ..write('unSyncedData: $unSyncedData, ')
          ..write('userData: $userData')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    id,
    syncing,
    sortName,
    parentId,
    partOfId,
    partNumber,
    totalParts,
    path,
    fileSize,
    videoFileName,
    trickPlayModel,
    mediaSegments,
    images,
    chapters,
    subtitles,
    unSyncedData,
    userData,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DatabaseItem &&
          other.userId == this.userId &&
          other.id == this.id &&
          other.syncing == this.syncing &&
          other.sortName == this.sortName &&
          other.parentId == this.parentId &&
          other.partOfId == this.partOfId &&
          other.partNumber == this.partNumber &&
          other.totalParts == this.totalParts &&
          other.path == this.path &&
          other.fileSize == this.fileSize &&
          other.videoFileName == this.videoFileName &&
          other.trickPlayModel == this.trickPlayModel &&
          other.mediaSegments == this.mediaSegments &&
          other.images == this.images &&
          other.chapters == this.chapters &&
          other.subtitles == this.subtitles &&
          other.unSyncedData == this.unSyncedData &&
          other.userData == this.userData);
}

class DatabaseItemsCompanion extends UpdateCompanion<DatabaseItem> {
  final Value<String> userId;
  final Value<String> id;
  final Value<bool> syncing;
  final Value<String?> sortName;
  final Value<String?> parentId;
  final Value<String?> partOfId;
  final Value<int?> partNumber;
  final Value<int?> totalParts;
  final Value<String?> path;
  final Value<int?> fileSize;
  final Value<String?> videoFileName;
  final Value<String?> trickPlayModel;
  final Value<String?> mediaSegments;
  final Value<String?> images;
  final Value<String?> chapters;
  final Value<String?> subtitles;
  final Value<bool> unSyncedData;
  final Value<String?> userData;
  final Value<int> rowid;
  const DatabaseItemsCompanion({
    this.userId = const Value.absent(),
    this.id = const Value.absent(),
    this.syncing = const Value.absent(),
    this.sortName = const Value.absent(),
    this.parentId = const Value.absent(),
    this.partOfId = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.totalParts = const Value.absent(),
    this.path = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.videoFileName = const Value.absent(),
    this.trickPlayModel = const Value.absent(),
    this.mediaSegments = const Value.absent(),
    this.images = const Value.absent(),
    this.chapters = const Value.absent(),
    this.subtitles = const Value.absent(),
    this.unSyncedData = const Value.absent(),
    this.userData = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DatabaseItemsCompanion.insert({
    required String userId,
    required String id,
    this.syncing = const Value.absent(),
    this.sortName = const Value.absent(),
    this.parentId = const Value.absent(),
    this.partOfId = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.totalParts = const Value.absent(),
    this.path = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.videoFileName = const Value.absent(),
    this.trickPlayModel = const Value.absent(),
    this.mediaSegments = const Value.absent(),
    this.images = const Value.absent(),
    this.chapters = const Value.absent(),
    this.subtitles = const Value.absent(),
    this.unSyncedData = const Value.absent(),
    this.userData = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       id = Value(id);
  static Insertable<DatabaseItem> custom({
    Expression<String>? userId,
    Expression<String>? id,
    Expression<bool>? syncing,
    Expression<String>? sortName,
    Expression<String>? parentId,
    Expression<String>? partOfId,
    Expression<int>? partNumber,
    Expression<int>? totalParts,
    Expression<String>? path,
    Expression<int>? fileSize,
    Expression<String>? videoFileName,
    Expression<String>? trickPlayModel,
    Expression<String>? mediaSegments,
    Expression<String>? images,
    Expression<String>? chapters,
    Expression<String>? subtitles,
    Expression<bool>? unSyncedData,
    Expression<String>? userData,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (id != null) 'id': id,
      if (syncing != null) 'syncing': syncing,
      if (sortName != null) 'sort_name': sortName,
      if (parentId != null) 'parent_id': parentId,
      if (partOfId != null) 'part_of_id': partOfId,
      if (partNumber != null) 'part_number': partNumber,
      if (totalParts != null) 'total_parts': totalParts,
      if (path != null) 'path': path,
      if (fileSize != null) 'file_size': fileSize,
      if (videoFileName != null) 'video_file_name': videoFileName,
      if (trickPlayModel != null) 'trick_play_model': trickPlayModel,
      if (mediaSegments != null) 'media_segments': mediaSegments,
      if (images != null) 'images': images,
      if (chapters != null) 'chapters': chapters,
      if (subtitles != null) 'subtitles': subtitles,
      if (unSyncedData != null) 'un_synced_data': unSyncedData,
      if (userData != null) 'user_data': userData,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DatabaseItemsCompanion copyWith({
    Value<String>? userId,
    Value<String>? id,
    Value<bool>? syncing,
    Value<String?>? sortName,
    Value<String?>? parentId,
    Value<String?>? partOfId,
    Value<int?>? partNumber,
    Value<int?>? totalParts,
    Value<String?>? path,
    Value<int?>? fileSize,
    Value<String?>? videoFileName,
    Value<String?>? trickPlayModel,
    Value<String?>? mediaSegments,
    Value<String?>? images,
    Value<String?>? chapters,
    Value<String?>? subtitles,
    Value<bool>? unSyncedData,
    Value<String?>? userData,
    Value<int>? rowid,
  }) {
    return DatabaseItemsCompanion(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      syncing: syncing ?? this.syncing,
      sortName: sortName ?? this.sortName,
      parentId: parentId ?? this.parentId,
      partOfId: partOfId ?? this.partOfId,
      partNumber: partNumber ?? this.partNumber,
      totalParts: totalParts ?? this.totalParts,
      path: path ?? this.path,
      fileSize: fileSize ?? this.fileSize,
      videoFileName: videoFileName ?? this.videoFileName,
      trickPlayModel: trickPlayModel ?? this.trickPlayModel,
      mediaSegments: mediaSegments ?? this.mediaSegments,
      images: images ?? this.images,
      chapters: chapters ?? this.chapters,
      subtitles: subtitles ?? this.subtitles,
      unSyncedData: unSyncedData ?? this.unSyncedData,
      userData: userData ?? this.userData,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncing.present) {
      map['syncing'] = Variable<bool>(syncing.value);
    }
    if (sortName.present) {
      map['sort_name'] = Variable<String>(sortName.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (partOfId.present) {
      map['part_of_id'] = Variable<String>(partOfId.value);
    }
    if (partNumber.present) {
      map['part_number'] = Variable<int>(partNumber.value);
    }
    if (totalParts.present) {
      map['total_parts'] = Variable<int>(totalParts.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (videoFileName.present) {
      map['video_file_name'] = Variable<String>(videoFileName.value);
    }
    if (trickPlayModel.present) {
      map['trick_play_model'] = Variable<String>(trickPlayModel.value);
    }
    if (mediaSegments.present) {
      map['media_segments'] = Variable<String>(mediaSegments.value);
    }
    if (images.present) {
      map['images'] = Variable<String>(images.value);
    }
    if (chapters.present) {
      map['chapters'] = Variable<String>(chapters.value);
    }
    if (subtitles.present) {
      map['subtitles'] = Variable<String>(subtitles.value);
    }
    if (unSyncedData.present) {
      map['un_synced_data'] = Variable<bool>(unSyncedData.value);
    }
    if (userData.present) {
      map['user_data'] = Variable<String>(userData.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DatabaseItemsCompanion(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('syncing: $syncing, ')
          ..write('sortName: $sortName, ')
          ..write('parentId: $parentId, ')
          ..write('partOfId: $partOfId, ')
          ..write('partNumber: $partNumber, ')
          ..write('totalParts: $totalParts, ')
          ..write('path: $path, ')
          ..write('fileSize: $fileSize, ')
          ..write('videoFileName: $videoFileName, ')
          ..write('trickPlayModel: $trickPlayModel, ')
          ..write('mediaSegments: $mediaSegments, ')
          ..write('images: $images, ')
          ..write('chapters: $chapters, ')
          ..write('subtitles: $subtitles, ')
          ..write('unSyncedData: $unSyncedData, ')
          ..write('userData: $userData, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DatabaseItemsTable databaseItems = $DatabaseItemsTable(this);
  late final Index databaseId = Index(
    'database_id',
    'CREATE INDEX database_id ON database_items (user_id, id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    databaseItems,
    databaseId,
  ];
}

typedef $$DatabaseItemsTableCreateCompanionBuilder =
    DatabaseItemsCompanion Function({
      required String userId,
      required String id,
      Value<bool> syncing,
      Value<String?> sortName,
      Value<String?> parentId,
      Value<String?> partOfId,
      Value<int?> partNumber,
      Value<int?> totalParts,
      Value<String?> path,
      Value<int?> fileSize,
      Value<String?> videoFileName,
      Value<String?> trickPlayModel,
      Value<String?> mediaSegments,
      Value<String?> images,
      Value<String?> chapters,
      Value<String?> subtitles,
      Value<bool> unSyncedData,
      Value<String?> userData,
      Value<int> rowid,
    });
typedef $$DatabaseItemsTableUpdateCompanionBuilder =
    DatabaseItemsCompanion Function({
      Value<String> userId,
      Value<String> id,
      Value<bool> syncing,
      Value<String?> sortName,
      Value<String?> parentId,
      Value<String?> partOfId,
      Value<int?> partNumber,
      Value<int?> totalParts,
      Value<String?> path,
      Value<int?> fileSize,
      Value<String?> videoFileName,
      Value<String?> trickPlayModel,
      Value<String?> mediaSegments,
      Value<String?> images,
      Value<String?> chapters,
      Value<String?> subtitles,
      Value<bool> unSyncedData,
      Value<String?> userData,
      Value<int> rowid,
    });

class $$DatabaseItemsTableFilterComposer
    extends Composer<_$AppDatabase, $DatabaseItemsTable> {
  $$DatabaseItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncing => $composableBuilder(
    column: $table.syncing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sortName => $composableBuilder(
    column: $table.sortName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partOfId => $composableBuilder(
    column: $table.partOfId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalParts => $composableBuilder(
    column: $table.totalParts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoFileName => $composableBuilder(
    column: $table.videoFileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trickPlayModel => $composableBuilder(
    column: $table.trickPlayModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaSegments => $composableBuilder(
    column: $table.mediaSegments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapters => $composableBuilder(
    column: $table.chapters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitles => $composableBuilder(
    column: $table.subtitles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get unSyncedData => $composableBuilder(
    column: $table.unSyncedData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userData => $composableBuilder(
    column: $table.userData,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DatabaseItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $DatabaseItemsTable> {
  $$DatabaseItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncing => $composableBuilder(
    column: $table.syncing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortName => $composableBuilder(
    column: $table.sortName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partOfId => $composableBuilder(
    column: $table.partOfId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalParts => $composableBuilder(
    column: $table.totalParts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoFileName => $composableBuilder(
    column: $table.videoFileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trickPlayModel => $composableBuilder(
    column: $table.trickPlayModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaSegments => $composableBuilder(
    column: $table.mediaSegments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapters => $composableBuilder(
    column: $table.chapters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitles => $composableBuilder(
    column: $table.subtitles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get unSyncedData => $composableBuilder(
    column: $table.unSyncedData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userData => $composableBuilder(
    column: $table.userData,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DatabaseItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DatabaseItemsTable> {
  $$DatabaseItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get syncing =>
      $composableBuilder(column: $table.syncing, builder: (column) => column);

  GeneratedColumn<String> get sortName =>
      $composableBuilder(column: $table.sortName, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get partOfId =>
      $composableBuilder(column: $table.partOfId, builder: (column) => column);

  GeneratedColumn<int> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalParts => $composableBuilder(
    column: $table.totalParts,
    builder: (column) => column,
  );

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<String> get videoFileName => $composableBuilder(
    column: $table.videoFileName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trickPlayModel => $composableBuilder(
    column: $table.trickPlayModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaSegments => $composableBuilder(
    column: $table.mediaSegments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get images =>
      $composableBuilder(column: $table.images, builder: (column) => column);

  GeneratedColumn<String> get chapters =>
      $composableBuilder(column: $table.chapters, builder: (column) => column);

  GeneratedColumn<String> get subtitles =>
      $composableBuilder(column: $table.subtitles, builder: (column) => column);

  GeneratedColumn<bool> get unSyncedData => $composableBuilder(
    column: $table.unSyncedData,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userData =>
      $composableBuilder(column: $table.userData, builder: (column) => column);
}

class $$DatabaseItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DatabaseItemsTable,
          DatabaseItem,
          $$DatabaseItemsTableFilterComposer,
          $$DatabaseItemsTableOrderingComposer,
          $$DatabaseItemsTableAnnotationComposer,
          $$DatabaseItemsTableCreateCompanionBuilder,
          $$DatabaseItemsTableUpdateCompanionBuilder,
          (
            DatabaseItem,
            BaseReferences<_$AppDatabase, $DatabaseItemsTable, DatabaseItem>,
          ),
          DatabaseItem,
          PrefetchHooks Function()
        > {
  $$DatabaseItemsTableTableManager(_$AppDatabase db, $DatabaseItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DatabaseItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DatabaseItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DatabaseItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<bool> syncing = const Value.absent(),
                Value<String?> sortName = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> partOfId = const Value.absent(),
                Value<int?> partNumber = const Value.absent(),
                Value<int?> totalParts = const Value.absent(),
                Value<String?> path = const Value.absent(),
                Value<int?> fileSize = const Value.absent(),
                Value<String?> videoFileName = const Value.absent(),
                Value<String?> trickPlayModel = const Value.absent(),
                Value<String?> mediaSegments = const Value.absent(),
                Value<String?> images = const Value.absent(),
                Value<String?> chapters = const Value.absent(),
                Value<String?> subtitles = const Value.absent(),
                Value<bool> unSyncedData = const Value.absent(),
                Value<String?> userData = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DatabaseItemsCompanion(
                userId: userId,
                id: id,
                syncing: syncing,
                sortName: sortName,
                parentId: parentId,
                partOfId: partOfId,
                partNumber: partNumber,
                totalParts: totalParts,
                path: path,
                fileSize: fileSize,
                videoFileName: videoFileName,
                trickPlayModel: trickPlayModel,
                mediaSegments: mediaSegments,
                images: images,
                chapters: chapters,
                subtitles: subtitles,
                unSyncedData: unSyncedData,
                userData: userData,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String id,
                Value<bool> syncing = const Value.absent(),
                Value<String?> sortName = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> partOfId = const Value.absent(),
                Value<int?> partNumber = const Value.absent(),
                Value<int?> totalParts = const Value.absent(),
                Value<String?> path = const Value.absent(),
                Value<int?> fileSize = const Value.absent(),
                Value<String?> videoFileName = const Value.absent(),
                Value<String?> trickPlayModel = const Value.absent(),
                Value<String?> mediaSegments = const Value.absent(),
                Value<String?> images = const Value.absent(),
                Value<String?> chapters = const Value.absent(),
                Value<String?> subtitles = const Value.absent(),
                Value<bool> unSyncedData = const Value.absent(),
                Value<String?> userData = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DatabaseItemsCompanion.insert(
                userId: userId,
                id: id,
                syncing: syncing,
                sortName: sortName,
                parentId: parentId,
                partOfId: partOfId,
                partNumber: partNumber,
                totalParts: totalParts,
                path: path,
                fileSize: fileSize,
                videoFileName: videoFileName,
                trickPlayModel: trickPlayModel,
                mediaSegments: mediaSegments,
                images: images,
                chapters: chapters,
                subtitles: subtitles,
                unSyncedData: unSyncedData,
                userData: userData,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DatabaseItemsTable, DatabaseItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DatabaseItemsTable,
                    DatabaseItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DatabaseItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DatabaseItemsTable,
      DatabaseItem,
      $$DatabaseItemsTableFilterComposer,
      $$DatabaseItemsTableOrderingComposer,
      $$DatabaseItemsTableAnnotationComposer,
      $$DatabaseItemsTableCreateCompanionBuilder,
      $$DatabaseItemsTableUpdateCompanionBuilder,
      (
        DatabaseItem,
        BaseReferences<_$AppDatabase, $DatabaseItemsTable, DatabaseItem>,
      ),
      DatabaseItem,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DatabaseItemsTableTableManager get databaseItems =>
      $$DatabaseItemsTableTableManager(_db, _db.databaseItems);
}
