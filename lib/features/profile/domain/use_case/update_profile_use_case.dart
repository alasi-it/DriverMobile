import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/auth/data/model/login_model/address_model.dart';
import 'package:isnad_worker/features/auth/data/model/login_model/contact_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class _CustomerModel {
  final String? nameAr;
  final String? nameEn;
  final String? gender;
  final String? identityType;
  final String? identityNumber;
  final String? email;
  final String? type;
  final String? commercialRegistrationNo;
  final String? classification;
  final String? dateOfBirth;
  final String? taxNumber;
  final String? nationalityId;
  final String? occupation;
  final String? employer;
  final String? preferredLanguage;
  final String? notes;
  final bool? isActive;

  _CustomerModel({
    this.nameAr,
    this.nameEn,
    this.gender,
    this.identityType,
    this.identityNumber,
    this.email,
    this.type,
    this.commercialRegistrationNo,
    this.classification,
    this.dateOfBirth,
    this.taxNumber,
    this.nationalityId,
    this.occupation,
    this.employer,
    this.preferredLanguage,
    this.notes,
    this.isActive,
  });

  Map<String, dynamic> toJson() => {
    if (nameAr != null) 'nameAr': nameAr,
    if (nameEn != null) 'nameEn': nameEn,
    if (gender != null) 'gender': gender,
    if (identityType != null) 'identityType': identityType,
    if (identityNumber != null) 'identityNumber': identityNumber,
    if (email != null) 'email': email,
    if (type != null) 'type': type,
    if (commercialRegistrationNo != null)
      'commercialRegistrationNo': commercialRegistrationNo,
    if (classification != null) 'classification': classification,
    if (dateOfBirth != null) 'dateOfBirth': dateOfBirth,
    if (taxNumber != null) 'taxNumber': taxNumber,
    if (nationalityId != null) 'nationalityId': nationalityId,
    if (occupation != null) 'occupation': occupation,
    if (employer != null) 'employer': employer,
    if (preferredLanguage != null) 'preferredLanguage': preferredLanguage,
    if (notes != null) 'notes': notes,
    if (isActive != null) 'isActive': isActive,
  };
}

class UpdateProfileUseCase
    implements UseCase<ProfileModel, UpdateProfileUseCaseParams> {
  final ProfileRepo repository;

  UpdateProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, ProfileModel>> call(
    UpdateProfileUseCaseParams params,
  ) async {
    return await repository.updateProfile(params);
  }
}

class UpdateProfileUseCaseParams {
  final String? userId;
  final String? phoneNumber;
  final File? profilePicture;
  final List<AddressModel>? addresses;
  final List<ContactModel>? contact;

  final String? nameAr;
  final String? nameEn;
  final String? gender;
  final String? identityType;
  final String? identityNumber;
  final String? email;
  final String? type;
  final String? commercialRegistrationNo;
  final String? classification;
  final String? dateOfBirth;
  final String? taxNumber;
  final String? nationalityId;
  final String? occupation;
  final String? employer;
  final String? preferredLanguage;
  final String? notes;
  final bool? isActive;

  UpdateProfileUseCaseParams({
    this.userId,
    this.phoneNumber,
    this.profilePicture,
    this.addresses,
    this.contact,
    this.nameAr,
    this.nameEn,
    this.gender,
    this.identityType,
    this.identityNumber,
    this.email,
    this.type,
    this.commercialRegistrationNo,
    this.classification,
    this.dateOfBirth,
    this.taxNumber,
    this.nationalityId,
    this.occupation,
    this.employer,
    this.preferredLanguage,
    this.notes,
    this.isActive,
  });

  _CustomerModel get _customer => _CustomerModel(
    nameAr: nameAr,
    nameEn: nameEn,
    gender: gender,
    identityType: identityType ?? 'nationalID',
    identityNumber: identityNumber,
    email: email,
    type: type ?? 'individual',
    commercialRegistrationNo: commercialRegistrationNo,
    classification: classification ?? 'normal',
    dateOfBirth: dateOfBirth,
    taxNumber: taxNumber,
    nationalityId: nationalityId,
    occupation: occupation,
    employer: employer,
    preferredLanguage: preferredLanguage,
    notes: notes,
    isActive: isActive,
  );

  Future<FormData> toFormData() async {
    final map = <String, dynamic>{
      if (userId != null) 'userId': userId,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      'customer': jsonEncode(_customer.toJson()),
      if (addresses != null && addresses!.isNotEmpty)
        'addresses': jsonEncode(addresses!.map((a) => a.toJson()).toList()),
      if (contact != null)
        'contacts': jsonEncode(contact!.map((a) => a.toJson()).toList()),
    };

    if (profilePicture != null) {
      map['ProfilePicture'] = await MultipartFile.fromFile(
        profilePicture!.path,
        filename: profilePicture!.path.split('/').last,
      );
    }

    return FormData.fromMap(map);
  }

  Map<String, dynamic> toMap() => {
    if (userId != null) 'userId': userId,
    if (phoneNumber != null) 'phoneNumber': phoneNumber,
    'customer': _customer.toJson(),
    if (addresses != null && addresses!.isNotEmpty)
      'addresses': addresses!.map((a) => a.toJson()).toList(),
    if (contact != null) 'contacts': contact!.map((a) => a.toJson()).toList(),
  };
}
