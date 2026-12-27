// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RosterDetailResponse _$RosterDetailResponseFromJson(
        Map<String, dynamic> json) =>
    _RosterDetailResponse(
      id: (json['id'] as num).toInt(),
      season: (json['season'] as num).toInt(),
      teamId: (json['team_id'] as num).toInt(),
      playerId: (json['player_id'] as num).toInt(),
      positionId: (json['position_id'] as num).toInt(),
      number: (json['number'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toInt(),
      experience: (json['experience'] as num?)?.toInt(),
      player:
          RosterPlayerResponse.fromJson(json['player'] as Map<String, dynamic>),
      position: RosterPositionResponse.fromJson(
          json['position'] as Map<String, dynamic>),
      team: TeamResponse.fromJson(json['team'] as Map<String, dynamic>),
      starter: json['starter'] == null
          ? null
          : RosterStarterResponse.fromJson(
              json['starter'] as Map<String, dynamic>),
      maddenAttributes: (json['madden_attributes'] as List<dynamic>)
          .map((e) =>
              MaddenAttributeResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      career: (json['career'] as List<dynamic>)
          .map((e) => RosterCareerResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RosterDetailResponseToJson(
        _RosterDetailResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'season': instance.season,
      'team_id': instance.teamId,
      'player_id': instance.playerId,
      'position_id': instance.positionId,
      'number': instance.number,
      'rating': instance.rating,
      'experience': instance.experience,
      'player': instance.player,
      'position': instance.position,
      'team': instance.team,
      'starter': instance.starter,
      'madden_attributes': instance.maddenAttributes,
      'career': instance.career,
    };

_RosterStarterResponse _$RosterStarterResponseFromJson(
        Map<String, dynamic> json) =>
    _RosterStarterResponse(
      odflg: (json['odflg'] as num).toInt(),
    );

Map<String, dynamic> _$RosterStarterResponseToJson(
        _RosterStarterResponse instance) =>
    <String, dynamic>{
      'odflg': instance.odflg,
    };

_RosterCareerResponse _$RosterCareerResponseFromJson(
        Map<String, dynamic> json) =>
    _RosterCareerResponse(
      rosterId: (json['roster_id'] as num).toInt(),
      season: (json['season'] as num).toInt(),
      team: TeamResponse.fromJson(json['team'] as Map<String, dynamic>),
      positionName: json['position_name'] as String,
      number: (json['number'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toInt(),
      experience: (json['experience'] as num?)?.toInt(),
      isStarter: json['is_starter'] as bool,
    );

Map<String, dynamic> _$RosterCareerResponseToJson(
        _RosterCareerResponse instance) =>
    <String, dynamic>{
      'roster_id': instance.rosterId,
      'season': instance.season,
      'team': instance.team,
      'position_name': instance.positionName,
      'number': instance.number,
      'rating': instance.rating,
      'experience': instance.experience,
      'is_starter': instance.isStarter,
    };
