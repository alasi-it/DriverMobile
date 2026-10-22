import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

class ContactUsUseCase implements UseCase<String, ContactUsUseCaseParams> {
  final ProfileRepo repository;

  ContactUsUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(ContactUsUseCaseParams params) async {
    return await repository.contactUs(params);
  }
}

class ContactUsUseCaseParams {
  final String fullName;
  final String emailAddress;
  final String phoneNumber;
  final String subject;
  final String message;

  ContactUsUseCaseParams({
    required this.fullName,
    required this.emailAddress,
    required this.phoneNumber,
    required this.subject,
    required this.message,
  });

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'emailAddress': emailAddress,
      'phoneNumber': phoneNumber,
      'subject': subject,
      'message': message,
    };
  }
}
