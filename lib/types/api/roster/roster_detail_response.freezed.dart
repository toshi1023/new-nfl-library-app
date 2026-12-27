// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roster_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RosterDetailResponse {
  int get id;
  int get season;
  @JsonKey(name: 'team_id')
  int get teamId;
  @JsonKey(name: 'player_id')
  int get playerId;
  @JsonKey(name: 'position_id')
  int get positionId;
  int? get number;
  int? get rating;
  int? get experience;
  RosterPlayerResponse get player;
  RosterPositionResponse get position;
  TeamResponse get team;

  /// スターターでなければ null
  RosterStarterResponse? get starter;
  @JsonKey(name: 'madden_attributes')
  List<MaddenAttributeResponse> get maddenAttributes;

  /// 同じ選手の全シーズンのロスター（season の降順。自身も含む）
  List<RosterCareerResponse> get career;

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RosterDetailResponseCopyWith<RosterDetailResponse> get copyWith =>
      _$RosterDetailResponseCopyWithImpl<RosterDetailResponse>(
          this as RosterDetailResponse, _$identity);

  /// Serializes this RosterDetailResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RosterDetailResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.season, season) || other.season == season) &&
            (identical(other.teamId, teamId) || other.teamId == teamId) &&
            (identical(other.playerId, playerId) ||
                other.playerId == playerId) &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.player, player) || other.player == player) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.starter, starter) || other.starter == starter) &&
            const DeepCollectionEquality()
                .equals(other.maddenAttributes, maddenAttributes) &&
            const DeepCollectionEquality().equals(other.career, career));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      season,
      teamId,
      playerId,
      positionId,
      number,
      rating,
      experience,
      player,
      position,
      team,
      starter,
      const DeepCollectionEquality().hash(maddenAttributes),
      const DeepCollectionEquality().hash(career));

  @override
  String toString() {
    return 'RosterDetailResponse(id: $id, season: $season, teamId: $teamId, playerId: $playerId, positionId: $positionId, number: $number, rating: $rating, experience: $experience, player: $player, position: $position, team: $team, starter: $starter, maddenAttributes: $maddenAttributes, career: $career)';
  }
}

/// @nodoc
abstract mixin class $RosterDetailResponseCopyWith<$Res> {
  factory $RosterDetailResponseCopyWith(RosterDetailResponse value,
          $Res Function(RosterDetailResponse) _then) =
      _$RosterDetailResponseCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int season,
      @JsonKey(name: 'team_id') int teamId,
      @JsonKey(name: 'player_id') int playerId,
      @JsonKey(name: 'position_id') int positionId,
      int? number,
      int? rating,
      int? experience,
      RosterPlayerResponse player,
      RosterPositionResponse position,
      TeamResponse team,
      RosterStarterResponse? starter,
      @JsonKey(name: 'madden_attributes')
      List<MaddenAttributeResponse> maddenAttributes,
      List<RosterCareerResponse> career});

  $RosterPlayerResponseCopyWith<$Res> get player;
  $RosterPositionResponseCopyWith<$Res> get position;
  $TeamResponseCopyWith<$Res> get team;
  $RosterStarterResponseCopyWith<$Res>? get starter;
}

/// @nodoc
class _$RosterDetailResponseCopyWithImpl<$Res>
    implements $RosterDetailResponseCopyWith<$Res> {
  _$RosterDetailResponseCopyWithImpl(this._self, this._then);

  final RosterDetailResponse _self;
  final $Res Function(RosterDetailResponse) _then;

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? season = null,
    Object? teamId = null,
    Object? playerId = null,
    Object? positionId = null,
    Object? number = freezed,
    Object? rating = freezed,
    Object? experience = freezed,
    Object? player = null,
    Object? position = null,
    Object? team = null,
    Object? starter = freezed,
    Object? maddenAttributes = null,
    Object? career = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      season: null == season
          ? _self.season
          : season // ignore: cast_nullable_to_non_nullable
              as int,
      teamId: null == teamId
          ? _self.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as int,
      playerId: null == playerId
          ? _self.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as int,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      rating: freezed == rating
          ? _self.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      experience: freezed == experience
          ? _self.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as int?,
      player: null == player
          ? _self.player
          : player // ignore: cast_nullable_to_non_nullable
              as RosterPlayerResponse,
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as RosterPositionResponse,
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as TeamResponse,
      starter: freezed == starter
          ? _self.starter
          : starter // ignore: cast_nullable_to_non_nullable
              as RosterStarterResponse?,
      maddenAttributes: null == maddenAttributes
          ? _self.maddenAttributes
          : maddenAttributes // ignore: cast_nullable_to_non_nullable
              as List<MaddenAttributeResponse>,
      career: null == career
          ? _self.career
          : career // ignore: cast_nullable_to_non_nullable
              as List<RosterCareerResponse>,
    ));
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterPlayerResponseCopyWith<$Res> get player {
    return $RosterPlayerResponseCopyWith<$Res>(_self.player, (value) {
      return _then(_self.copyWith(player: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterPositionResponseCopyWith<$Res> get position {
    return $RosterPositionResponseCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TeamResponseCopyWith<$Res> get team {
    return $TeamResponseCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterStarterResponseCopyWith<$Res>? get starter {
    if (_self.starter == null) {
      return null;
    }

    return $RosterStarterResponseCopyWith<$Res>(_self.starter!, (value) {
      return _then(_self.copyWith(starter: value));
    });
  }
}

/// Adds pattern-matching-related methods to [RosterDetailResponse].
extension RosterDetailResponsePatterns on RosterDetailResponse {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RosterDetailResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_RosterDetailResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RosterDetailResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int id,
            int season,
            @JsonKey(name: 'team_id') int teamId,
            @JsonKey(name: 'player_id') int playerId,
            @JsonKey(name: 'position_id') int positionId,
            int? number,
            int? rating,
            int? experience,
            RosterPlayerResponse player,
            RosterPositionResponse position,
            TeamResponse team,
            RosterStarterResponse? starter,
            @JsonKey(name: 'madden_attributes')
            List<MaddenAttributeResponse> maddenAttributes,
            List<RosterCareerResponse> career)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse() when $default != null:
        return $default(
            _that.id,
            _that.season,
            _that.teamId,
            _that.playerId,
            _that.positionId,
            _that.number,
            _that.rating,
            _that.experience,
            _that.player,
            _that.position,
            _that.team,
            _that.starter,
            _that.maddenAttributes,
            _that.career);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int id,
            int season,
            @JsonKey(name: 'team_id') int teamId,
            @JsonKey(name: 'player_id') int playerId,
            @JsonKey(name: 'position_id') int positionId,
            int? number,
            int? rating,
            int? experience,
            RosterPlayerResponse player,
            RosterPositionResponse position,
            TeamResponse team,
            RosterStarterResponse? starter,
            @JsonKey(name: 'madden_attributes')
            List<MaddenAttributeResponse> maddenAttributes,
            List<RosterCareerResponse> career)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse():
        return $default(
            _that.id,
            _that.season,
            _that.teamId,
            _that.playerId,
            _that.positionId,
            _that.number,
            _that.rating,
            _that.experience,
            _that.player,
            _that.position,
            _that.team,
            _that.starter,
            _that.maddenAttributes,
            _that.career);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int id,
            int season,
            @JsonKey(name: 'team_id') int teamId,
            @JsonKey(name: 'player_id') int playerId,
            @JsonKey(name: 'position_id') int positionId,
            int? number,
            int? rating,
            int? experience,
            RosterPlayerResponse player,
            RosterPositionResponse position,
            TeamResponse team,
            RosterStarterResponse? starter,
            @JsonKey(name: 'madden_attributes')
            List<MaddenAttributeResponse> maddenAttributes,
            List<RosterCareerResponse> career)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterDetailResponse() when $default != null:
        return $default(
            _that.id,
            _that.season,
            _that.teamId,
            _that.playerId,
            _that.positionId,
            _that.number,
            _that.rating,
            _that.experience,
            _that.player,
            _that.position,
            _that.team,
            _that.starter,
            _that.maddenAttributes,
            _that.career);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RosterDetailResponse implements RosterDetailResponse {
  const _RosterDetailResponse(
      {required this.id,
      required this.season,
      @JsonKey(name: 'team_id') required this.teamId,
      @JsonKey(name: 'player_id') required this.playerId,
      @JsonKey(name: 'position_id') required this.positionId,
      this.number,
      this.rating,
      this.experience,
      required this.player,
      required this.position,
      required this.team,
      this.starter,
      @JsonKey(name: 'madden_attributes')
      required final List<MaddenAttributeResponse> maddenAttributes,
      required final List<RosterCareerResponse> career})
      : _maddenAttributes = maddenAttributes,
        _career = career;
  factory _RosterDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterDetailResponseFromJson(json);

  @override
  final int id;
  @override
  final int season;
  @override
  @JsonKey(name: 'team_id')
  final int teamId;
  @override
  @JsonKey(name: 'player_id')
  final int playerId;
  @override
  @JsonKey(name: 'position_id')
  final int positionId;
  @override
  final int? number;
  @override
  final int? rating;
  @override
  final int? experience;
  @override
  final RosterPlayerResponse player;
  @override
  final RosterPositionResponse position;
  @override
  final TeamResponse team;

  /// スターターでなければ null
  @override
  final RosterStarterResponse? starter;
  final List<MaddenAttributeResponse> _maddenAttributes;
  @override
  @JsonKey(name: 'madden_attributes')
  List<MaddenAttributeResponse> get maddenAttributes {
    if (_maddenAttributes is EqualUnmodifiableListView)
      return _maddenAttributes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_maddenAttributes);
  }

  /// 同じ選手の全シーズンのロスター（season の降順。自身も含む）
  final List<RosterCareerResponse> _career;

  /// 同じ選手の全シーズンのロスター（season の降順。自身も含む）
  @override
  List<RosterCareerResponse> get career {
    if (_career is EqualUnmodifiableListView) return _career;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_career);
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RosterDetailResponseCopyWith<_RosterDetailResponse> get copyWith =>
      __$RosterDetailResponseCopyWithImpl<_RosterDetailResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RosterDetailResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RosterDetailResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.season, season) || other.season == season) &&
            (identical(other.teamId, teamId) || other.teamId == teamId) &&
            (identical(other.playerId, playerId) ||
                other.playerId == playerId) &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.player, player) || other.player == player) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.starter, starter) || other.starter == starter) &&
            const DeepCollectionEquality()
                .equals(other._maddenAttributes, _maddenAttributes) &&
            const DeepCollectionEquality().equals(other._career, _career));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      season,
      teamId,
      playerId,
      positionId,
      number,
      rating,
      experience,
      player,
      position,
      team,
      starter,
      const DeepCollectionEquality().hash(_maddenAttributes),
      const DeepCollectionEquality().hash(_career));

  @override
  String toString() {
    return 'RosterDetailResponse(id: $id, season: $season, teamId: $teamId, playerId: $playerId, positionId: $positionId, number: $number, rating: $rating, experience: $experience, player: $player, position: $position, team: $team, starter: $starter, maddenAttributes: $maddenAttributes, career: $career)';
  }
}

/// @nodoc
abstract mixin class _$RosterDetailResponseCopyWith<$Res>
    implements $RosterDetailResponseCopyWith<$Res> {
  factory _$RosterDetailResponseCopyWith(_RosterDetailResponse value,
          $Res Function(_RosterDetailResponse) _then) =
      __$RosterDetailResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int season,
      @JsonKey(name: 'team_id') int teamId,
      @JsonKey(name: 'player_id') int playerId,
      @JsonKey(name: 'position_id') int positionId,
      int? number,
      int? rating,
      int? experience,
      RosterPlayerResponse player,
      RosterPositionResponse position,
      TeamResponse team,
      RosterStarterResponse? starter,
      @JsonKey(name: 'madden_attributes')
      List<MaddenAttributeResponse> maddenAttributes,
      List<RosterCareerResponse> career});

  @override
  $RosterPlayerResponseCopyWith<$Res> get player;
  @override
  $RosterPositionResponseCopyWith<$Res> get position;
  @override
  $TeamResponseCopyWith<$Res> get team;
  @override
  $RosterStarterResponseCopyWith<$Res>? get starter;
}

/// @nodoc
class __$RosterDetailResponseCopyWithImpl<$Res>
    implements _$RosterDetailResponseCopyWith<$Res> {
  __$RosterDetailResponseCopyWithImpl(this._self, this._then);

  final _RosterDetailResponse _self;
  final $Res Function(_RosterDetailResponse) _then;

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? season = null,
    Object? teamId = null,
    Object? playerId = null,
    Object? positionId = null,
    Object? number = freezed,
    Object? rating = freezed,
    Object? experience = freezed,
    Object? player = null,
    Object? position = null,
    Object? team = null,
    Object? starter = freezed,
    Object? maddenAttributes = null,
    Object? career = null,
  }) {
    return _then(_RosterDetailResponse(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      season: null == season
          ? _self.season
          : season // ignore: cast_nullable_to_non_nullable
              as int,
      teamId: null == teamId
          ? _self.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as int,
      playerId: null == playerId
          ? _self.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as int,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      rating: freezed == rating
          ? _self.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      experience: freezed == experience
          ? _self.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as int?,
      player: null == player
          ? _self.player
          : player // ignore: cast_nullable_to_non_nullable
              as RosterPlayerResponse,
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as RosterPositionResponse,
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as TeamResponse,
      starter: freezed == starter
          ? _self.starter
          : starter // ignore: cast_nullable_to_non_nullable
              as RosterStarterResponse?,
      maddenAttributes: null == maddenAttributes
          ? _self._maddenAttributes
          : maddenAttributes // ignore: cast_nullable_to_non_nullable
              as List<MaddenAttributeResponse>,
      career: null == career
          ? _self._career
          : career // ignore: cast_nullable_to_non_nullable
              as List<RosterCareerResponse>,
    ));
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterPlayerResponseCopyWith<$Res> get player {
    return $RosterPlayerResponseCopyWith<$Res>(_self.player, (value) {
      return _then(_self.copyWith(player: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterPositionResponseCopyWith<$Res> get position {
    return $RosterPositionResponseCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TeamResponseCopyWith<$Res> get team {
    return $TeamResponseCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }

  /// Create a copy of RosterDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RosterStarterResponseCopyWith<$Res>? get starter {
    if (_self.starter == null) {
      return null;
    }

    return $RosterStarterResponseCopyWith<$Res>(_self.starter!, (value) {
      return _then(_self.copyWith(starter: value));
    });
  }
}

/// @nodoc
mixin _$RosterStarterResponse {
  /// 攻守フラグ（1: Offence, 0: Defence）
  int get odflg;

  /// Create a copy of RosterStarterResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RosterStarterResponseCopyWith<RosterStarterResponse> get copyWith =>
      _$RosterStarterResponseCopyWithImpl<RosterStarterResponse>(
          this as RosterStarterResponse, _$identity);

  /// Serializes this RosterStarterResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RosterStarterResponse &&
            (identical(other.odflg, odflg) || other.odflg == odflg));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, odflg);

  @override
  String toString() {
    return 'RosterStarterResponse(odflg: $odflg)';
  }
}

/// @nodoc
abstract mixin class $RosterStarterResponseCopyWith<$Res> {
  factory $RosterStarterResponseCopyWith(RosterStarterResponse value,
          $Res Function(RosterStarterResponse) _then) =
      _$RosterStarterResponseCopyWithImpl;
  @useResult
  $Res call({int odflg});
}

/// @nodoc
class _$RosterStarterResponseCopyWithImpl<$Res>
    implements $RosterStarterResponseCopyWith<$Res> {
  _$RosterStarterResponseCopyWithImpl(this._self, this._then);

  final RosterStarterResponse _self;
  final $Res Function(RosterStarterResponse) _then;

  /// Create a copy of RosterStarterResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? odflg = null,
  }) {
    return _then(_self.copyWith(
      odflg: null == odflg
          ? _self.odflg
          : odflg // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [RosterStarterResponse].
extension RosterStarterResponsePatterns on RosterStarterResponse {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RosterStarterResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_RosterStarterResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RosterStarterResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(int odflg)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse() when $default != null:
        return $default(_that.odflg);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(int odflg) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse():
        return $default(_that.odflg);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(int odflg)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterStarterResponse() when $default != null:
        return $default(_that.odflg);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RosterStarterResponse implements RosterStarterResponse {
  const _RosterStarterResponse({required this.odflg});
  factory _RosterStarterResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterStarterResponseFromJson(json);

  /// 攻守フラグ（1: Offence, 0: Defence）
  @override
  final int odflg;

  /// Create a copy of RosterStarterResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RosterStarterResponseCopyWith<_RosterStarterResponse> get copyWith =>
      __$RosterStarterResponseCopyWithImpl<_RosterStarterResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RosterStarterResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RosterStarterResponse &&
            (identical(other.odflg, odflg) || other.odflg == odflg));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, odflg);

  @override
  String toString() {
    return 'RosterStarterResponse(odflg: $odflg)';
  }
}

/// @nodoc
abstract mixin class _$RosterStarterResponseCopyWith<$Res>
    implements $RosterStarterResponseCopyWith<$Res> {
  factory _$RosterStarterResponseCopyWith(_RosterStarterResponse value,
          $Res Function(_RosterStarterResponse) _then) =
      __$RosterStarterResponseCopyWithImpl;
  @override
  @useResult
  $Res call({int odflg});
}

/// @nodoc
class __$RosterStarterResponseCopyWithImpl<$Res>
    implements _$RosterStarterResponseCopyWith<$Res> {
  __$RosterStarterResponseCopyWithImpl(this._self, this._then);

  final _RosterStarterResponse _self;
  final $Res Function(_RosterStarterResponse) _then;

  /// Create a copy of RosterStarterResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? odflg = null,
  }) {
    return _then(_RosterStarterResponse(
      odflg: null == odflg
          ? _self.odflg
          : odflg // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$RosterCareerResponse {
  @JsonKey(name: 'roster_id')
  int get rosterId;
  int get season;
  TeamResponse get team;
  @JsonKey(name: 'position_name')
  String get positionName;
  int? get number;
  int? get rating;
  int? get experience;
  @JsonKey(name: 'is_starter')
  bool get isStarter;

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RosterCareerResponseCopyWith<RosterCareerResponse> get copyWith =>
      _$RosterCareerResponseCopyWithImpl<RosterCareerResponse>(
          this as RosterCareerResponse, _$identity);

  /// Serializes this RosterCareerResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RosterCareerResponse &&
            (identical(other.rosterId, rosterId) ||
                other.rosterId == rosterId) &&
            (identical(other.season, season) || other.season == season) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.positionName, positionName) ||
                other.positionName == positionName) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.isStarter, isStarter) ||
                other.isStarter == isStarter));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, rosterId, season, team,
      positionName, number, rating, experience, isStarter);

  @override
  String toString() {
    return 'RosterCareerResponse(rosterId: $rosterId, season: $season, team: $team, positionName: $positionName, number: $number, rating: $rating, experience: $experience, isStarter: $isStarter)';
  }
}

/// @nodoc
abstract mixin class $RosterCareerResponseCopyWith<$Res> {
  factory $RosterCareerResponseCopyWith(RosterCareerResponse value,
          $Res Function(RosterCareerResponse) _then) =
      _$RosterCareerResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'roster_id') int rosterId,
      int season,
      TeamResponse team,
      @JsonKey(name: 'position_name') String positionName,
      int? number,
      int? rating,
      int? experience,
      @JsonKey(name: 'is_starter') bool isStarter});

  $TeamResponseCopyWith<$Res> get team;
}

/// @nodoc
class _$RosterCareerResponseCopyWithImpl<$Res>
    implements $RosterCareerResponseCopyWith<$Res> {
  _$RosterCareerResponseCopyWithImpl(this._self, this._then);

  final RosterCareerResponse _self;
  final $Res Function(RosterCareerResponse) _then;

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rosterId = null,
    Object? season = null,
    Object? team = null,
    Object? positionName = null,
    Object? number = freezed,
    Object? rating = freezed,
    Object? experience = freezed,
    Object? isStarter = null,
  }) {
    return _then(_self.copyWith(
      rosterId: null == rosterId
          ? _self.rosterId
          : rosterId // ignore: cast_nullable_to_non_nullable
              as int,
      season: null == season
          ? _self.season
          : season // ignore: cast_nullable_to_non_nullable
              as int,
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as TeamResponse,
      positionName: null == positionName
          ? _self.positionName
          : positionName // ignore: cast_nullable_to_non_nullable
              as String,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      rating: freezed == rating
          ? _self.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      experience: freezed == experience
          ? _self.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as int?,
      isStarter: null == isStarter
          ? _self.isStarter
          : isStarter // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TeamResponseCopyWith<$Res> get team {
    return $TeamResponseCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }
}

/// Adds pattern-matching-related methods to [RosterCareerResponse].
extension RosterCareerResponsePatterns on RosterCareerResponse {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RosterCareerResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_RosterCareerResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RosterCareerResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'roster_id') int rosterId,
            int season,
            TeamResponse team,
            @JsonKey(name: 'position_name') String positionName,
            int? number,
            int? rating,
            int? experience,
            @JsonKey(name: 'is_starter') bool isStarter)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse() when $default != null:
        return $default(
            _that.rosterId,
            _that.season,
            _that.team,
            _that.positionName,
            _that.number,
            _that.rating,
            _that.experience,
            _that.isStarter);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'roster_id') int rosterId,
            int season,
            TeamResponse team,
            @JsonKey(name: 'position_name') String positionName,
            int? number,
            int? rating,
            int? experience,
            @JsonKey(name: 'is_starter') bool isStarter)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse():
        return $default(
            _that.rosterId,
            _that.season,
            _that.team,
            _that.positionName,
            _that.number,
            _that.rating,
            _that.experience,
            _that.isStarter);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'roster_id') int rosterId,
            int season,
            TeamResponse team,
            @JsonKey(name: 'position_name') String positionName,
            int? number,
            int? rating,
            int? experience,
            @JsonKey(name: 'is_starter') bool isStarter)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RosterCareerResponse() when $default != null:
        return $default(
            _that.rosterId,
            _that.season,
            _that.team,
            _that.positionName,
            _that.number,
            _that.rating,
            _that.experience,
            _that.isStarter);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RosterCareerResponse implements RosterCareerResponse {
  const _RosterCareerResponse(
      {@JsonKey(name: 'roster_id') required this.rosterId,
      required this.season,
      required this.team,
      @JsonKey(name: 'position_name') required this.positionName,
      this.number,
      this.rating,
      this.experience,
      @JsonKey(name: 'is_starter') required this.isStarter});
  factory _RosterCareerResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterCareerResponseFromJson(json);

  @override
  @JsonKey(name: 'roster_id')
  final int rosterId;
  @override
  final int season;
  @override
  final TeamResponse team;
  @override
  @JsonKey(name: 'position_name')
  final String positionName;
  @override
  final int? number;
  @override
  final int? rating;
  @override
  final int? experience;
  @override
  @JsonKey(name: 'is_starter')
  final bool isStarter;

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RosterCareerResponseCopyWith<_RosterCareerResponse> get copyWith =>
      __$RosterCareerResponseCopyWithImpl<_RosterCareerResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RosterCareerResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RosterCareerResponse &&
            (identical(other.rosterId, rosterId) ||
                other.rosterId == rosterId) &&
            (identical(other.season, season) || other.season == season) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.positionName, positionName) ||
                other.positionName == positionName) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.isStarter, isStarter) ||
                other.isStarter == isStarter));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, rosterId, season, team,
      positionName, number, rating, experience, isStarter);

  @override
  String toString() {
    return 'RosterCareerResponse(rosterId: $rosterId, season: $season, team: $team, positionName: $positionName, number: $number, rating: $rating, experience: $experience, isStarter: $isStarter)';
  }
}

/// @nodoc
abstract mixin class _$RosterCareerResponseCopyWith<$Res>
    implements $RosterCareerResponseCopyWith<$Res> {
  factory _$RosterCareerResponseCopyWith(_RosterCareerResponse value,
          $Res Function(_RosterCareerResponse) _then) =
      __$RosterCareerResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'roster_id') int rosterId,
      int season,
      TeamResponse team,
      @JsonKey(name: 'position_name') String positionName,
      int? number,
      int? rating,
      int? experience,
      @JsonKey(name: 'is_starter') bool isStarter});

  @override
  $TeamResponseCopyWith<$Res> get team;
}

/// @nodoc
class __$RosterCareerResponseCopyWithImpl<$Res>
    implements _$RosterCareerResponseCopyWith<$Res> {
  __$RosterCareerResponseCopyWithImpl(this._self, this._then);

  final _RosterCareerResponse _self;
  final $Res Function(_RosterCareerResponse) _then;

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? rosterId = null,
    Object? season = null,
    Object? team = null,
    Object? positionName = null,
    Object? number = freezed,
    Object? rating = freezed,
    Object? experience = freezed,
    Object? isStarter = null,
  }) {
    return _then(_RosterCareerResponse(
      rosterId: null == rosterId
          ? _self.rosterId
          : rosterId // ignore: cast_nullable_to_non_nullable
              as int,
      season: null == season
          ? _self.season
          : season // ignore: cast_nullable_to_non_nullable
              as int,
      team: null == team
          ? _self.team
          : team // ignore: cast_nullable_to_non_nullable
              as TeamResponse,
      positionName: null == positionName
          ? _self.positionName
          : positionName // ignore: cast_nullable_to_non_nullable
              as String,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as int?,
      rating: freezed == rating
          ? _self.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as int?,
      experience: freezed == experience
          ? _self.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as int?,
      isStarter: null == isStarter
          ? _self.isStarter
          : isStarter // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of RosterCareerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TeamResponseCopyWith<$Res> get team {
    return $TeamResponseCopyWith<$Res>(_self.team, (value) {
      return _then(_self.copyWith(team: value));
    });
  }
}

// dart format on
