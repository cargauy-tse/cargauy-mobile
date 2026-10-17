// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sesion_guardada.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SesionGuardada _$SesionGuardadaFromJson(Map<String, dynamic> json) =>
    SesionGuardada(
      token: json['token'] as String,
      expiraEn: DateTime.parse(json['expiraEn'] as String),
      rol: json['rol'] as String,
      ci: json['ci'] as String,
      nombre: json['nombre'] as String,
      apellido: json['apellido'] as String,
    );

Map<String, dynamic> _$SesionGuardadaToJson(SesionGuardada instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expiraEn': instance.expiraEn.toIso8601String(),
      'rol': instance.rol,
      'ci': instance.ci,
      'nombre': instance.nombre,
      'apellido': instance.apellido,
    };
