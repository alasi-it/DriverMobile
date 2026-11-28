import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:isnad_worker/core/file_management/data/data_source/file_management_remote_data_source.dart';
import 'package:isnad_worker/core/file_management/data/repo/file_management_repo_imp.dart';
import 'package:isnad_worker/core/file_management/domain/repo/file_management_repo.dart';
import 'package:isnad_worker/core/file_management/domain/use_case/download_file_use_case.dart';
import 'package:isnad_worker/core/file_management/domain/use_case/get_file_content_use_case.dart';
import 'package:isnad_worker/core/file_management/domain/use_case/get_files_use_case.dart';
import 'package:isnad_worker/core/file_management/domain/use_case/upload_file_use_case.dart';
// import 'package:isnad_worker/core/lookups/data/data_source/lookups_remote_data_source.dart';
// import 'package:isnad_worker/core/lookups/data/repo/lookups_repo_impl.dart';
// import 'package:isnad_worker/core/lookups/domain/repo/lookups_repo.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_cities_use_case.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_countries_use_case.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_job_titles_use_case.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_languages_use_case.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_private_services_use_case.dart';
// import 'package:isnad_worker/core/lookups/domain/use_case/get_skills_use_case.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/services/social_auth_service.dart';
import 'package:isnad_worker/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:isnad_worker/features/auth/data/repo/auth_repo_imp.dart';
import 'package:isnad_worker/features/auth/domain/repo/auth_repo.dart';
import 'package:isnad_worker/features/auth/domain/use_case/check_otp_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/confirm_forget_password_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/create_account_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/forget_password_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/login_social_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/login_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/logout_use_case.dart';
import 'package:isnad_worker/features/auth/domain/use_case/send_otp_use_case.dart';
import 'package:isnad_worker/features/home/data/data_source/home_remote_data_source.dart';
import 'package:isnad_worker/features/home/data/repo/home_repo_imp.dart';
import 'package:isnad_worker/features/home/domain/repo/home_repo.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';
import 'package:isnad_worker/features/notification/data/data_source/notification_remote_data_source.dart';
import 'package:isnad_worker/features/notification/data/repo/notification_repo_impl.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_unread_notifications_count_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/mark_all_notifications_as_read_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/mark_notification_as_read_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/register_push_device_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/unregister_push_device_use_case.dart';
import 'package:isnad_worker/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:isnad_worker/features/profile/data/repo/profile_repo_imp.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/first_login_reset_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/get_profile_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_image_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_profile_use_case.dart';
import 'package:isnad_worker/features/trips/data/data_source/trips_remote_data_source.dart';
import 'package:isnad_worker/features/trips/data/repo/trips_repo_imp.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';
import 'package:isnad_worker/features/trips/domain/use_case/confirm_delivery_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/create_proof_directory_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/get_cancellation_reasons_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/get_trip_details_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/request_trip_cancellation_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/send_delivery_otp_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/start_trip_use_case.dart';
import 'package:isnad_worker/features/trips_history/data/data_source/trips_history_remote_data_source.dart';
import 'package:isnad_worker/features/trips_history/data/repo/trips_history_repo_imp.dart';
import 'package:isnad_worker/features/trips_history/domain/repo/trips_history_repo.dart';
import 'package:isnad_worker/features/trips_history/domain/use_case/get_trips_counters_use_case.dart';

final sl = GetIt.instance;

class ServiceLocator {
  Future<void> init() async {
    // Core / Network
    sl.registerLazySingleton<DioHelper>(() => DioHelper());
    sl.registerLazySingleton<Connectivity>(() => Connectivity());
    sl.registerLazySingleton<InternetConnection>(() => InternetConnection());
    sl.registerLazySingleton<SocialAuthService>(() => SocialAuthService());

    // NetworkInfo
    sl.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(
        connectivity: sl<Connectivity>(),
        internetChecker: sl<InternetConnection>(),
      ),
    );

    // Data sources
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<TripsHistoryRemoteDataSource>(
      () => TripsHistoryRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<TripsRemoteDataSource>(
      () => TripsRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<NotificationRemoteDataSource>(
      () => NotificationRemoteDataSourceImpl(networkManager: sl()),
    );
    sl.registerLazySingleton<FileManagementRemoteDataSource>(
      () => FileManagementRemoteDataSourceImpl(networkManager: sl()),
    );
    // sl.registerLazySingleton<LookupsRemoteDataSource>(
    // () => LookupsRemoteDataSourceImpl(networkManager: sl()),
    // );
    sl.registerLazySingleton<UploadFileUseCase>(
      () => UploadFileUseCase(repository: sl()),
    );
    sl.registerLazySingleton<GetFilesUseCase>(
      () => GetFilesUseCase(repository: sl()),
    );
    sl.registerLazySingleton<GetFileContentUseCase>(
      () => GetFileContentUseCase(repository: sl()),
    );
    sl.registerLazySingleton<DownloadFileUseCase>(
      () => DownloadFileUseCase(repository: sl()),
    );
    //repo
    sl.registerLazySingleton<AuthRepo>(
      () => AuthRepoImp(
        authRemoteDataSource: sl(),
        networkInfo: sl(),
        socialAuthService: sl(),
      ),
    );
    sl.registerLazySingleton<ProfileRepo>(
      () => ProfileRepoImp(
        profileRemoteDataSource: sl(),
        networkInfo: sl(),
        socialAuthService: sl(),
      ),
    );
    sl.registerLazySingleton<HomeRepo>(
      () => HomeRepoImp(homeRemoteDataSource: sl(), networkInfo: sl()),
    );
    sl.registerLazySingleton<TripsHistoryRepo>(
      () => TripsHistoryRepoImp(
        tripsHistoryRemoteDataSource: sl(),
        networkInfo: sl(),
      ),
    );
    sl.registerLazySingleton<TripsRepo>(
      () => TripsRepoImp(tripsRemoteDataSource: sl(), networkInfo: sl()),
    );
    sl.registerLazySingleton<NotificationRepo>(
      () => NotificationRepoImpl(remoteDataSource: sl(), networkInfo: sl()),
    );
    sl.registerLazySingleton<FileManagementRepo>(
      () => FileManagementRepoImp(remoteDataSource: sl(), networkInfo: sl()),
    );
    // sl.registerLazySingleton<LookupsRepo>(
    // () => LookupsRepoImpl(remoteDataSource: sl(), networkInfo: sl()),
    // );

    // Auth use cases
    sl.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(repository: sl()),
    );
    sl.registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(repository: sl()),
    );
    sl.registerLazySingleton<LoginSocialUseCase>(
      () => LoginSocialUseCase(repository: sl()),
    );
    sl.registerLazySingleton<CreateAccountUseCase>(
      () => CreateAccountUseCase(repository: sl()),
    );
    sl.registerLazySingleton<SendOtpUseCase>(
      () => SendOtpUseCase(repository: sl()),
    );
    sl.registerLazySingleton<CheckOtpUseCase>(
      () => CheckOtpUseCase(repository: sl()),
    );
    sl.registerLazySingleton<ForgetPasswordUseCase>(
      () => ForgetPasswordUseCase(repository: sl()),
    );
    sl.registerLazySingleton<ConfirmForgetPasswordUseCase>(
      () => ConfirmForgetPasswordUseCase(repository: sl()),
    );

    // Profile use cases
    sl.registerLazySingleton<GetProfileUseCase>(
      () => GetProfileUseCase(repository: sl()),
    );
    sl.registerLazySingleton<UpdateProfileUseCase>(
      () => UpdateProfileUseCase(repository: sl()),
    );
    sl.registerLazySingleton<UpdateImageUseCase>(
      () => UpdateImageUseCase(repository: sl()),
    );
    sl.registerLazySingleton<ChangePasswordUseCase>(
      () => ChangePasswordUseCase(repository: sl()),
    );
    sl.registerLazySingleton<FirstLoginResetPasswordUseCase>(
      () => FirstLoginResetPasswordUseCase(repository: sl()),
    );
    sl.registerLazySingleton<ContactUsUseCase>(
      () => ContactUsUseCase(repository: sl()),
    );

    // Home use cases
    sl.registerLazySingleton<GetHomeTripsUseCase>(
      () => GetHomeTripsUseCase(repository: sl()),
    );

    // Trips history use cases
    sl.registerLazySingleton<GetTripsCountersUseCase>(
      () => GetTripsCountersUseCase(repository: sl()),
    );

    // Trips use cases
    sl.registerLazySingleton<GetTripDetailsUseCase>(
      () => GetTripDetailsUseCase(repository: sl()),
    );
    sl.registerLazySingleton<StartTripUseCase>(
      () => StartTripUseCase(repository: sl()),
    );
    sl.registerLazySingleton<GetCancellationReasonsUseCase>(
      () => GetCancellationReasonsUseCase(repository: sl()),
    );
    sl.registerLazySingleton<RequestTripCancellationUseCase>(
      () => RequestTripCancellationUseCase(repository: sl()),
    );
    sl.registerLazySingleton<CreateProofDirectoryUseCase>(
      () => CreateProofDirectoryUseCase(repository: sl()),
    );
    sl.registerLazySingleton<SendDeliveryOtpUseCase>(
      () => SendDeliveryOtpUseCase(repository: sl()),
    );
    sl.registerLazySingleton<ConfirmDeliveryUseCase>(
      () => ConfirmDeliveryUseCase(repository: sl()),
    );

    // Notification use cases
    sl.registerLazySingleton<GetNotificationsUseCase>(
      () => GetNotificationsUseCase(repository: sl()),
    );
    sl.registerLazySingleton<GetUnreadNotificationsCountUseCase>(
      () => GetUnreadNotificationsCountUseCase(repository: sl()),
    );
    sl.registerLazySingleton<MarkNotificationAsReadUseCase>(
      () => MarkNotificationAsReadUseCase(repository: sl()),
    );
    sl.registerLazySingleton<MarkAllNotificationsAsReadUseCase>(
      () => MarkAllNotificationsAsReadUseCase(repository: sl()),
    );
    sl.registerLazySingleton<RegisterPushDeviceUseCase>(
      () => RegisterPushDeviceUseCase(repository: sl()),
    );
    sl.registerLazySingleton<UnregisterPushDeviceUseCase>(
      () => UnregisterPushDeviceUseCase(repository: sl()),
    );

    // Lookups use cases
    // sl.registerLazySingleton<GetCountriesUseCase>(
    // () => GetCountriesUseCase(repository: sl()),
    // );
    // sl.registerLazySingleton<GetCitiesUseCase>(
    // () => GetCitiesUseCase(repository: sl()),
    // );
    // sl.registerLazySingleton<GetJobTitlesUseCase>(
    // () => GetJobTitlesUseCase(repository: sl()),
    // );
    // sl.registerLazySingleton<GetSkillsUseCase>(
    // () => GetSkillsUseCase(repository: sl()),
    // );
    // sl.registerLazySingleton<GetLanguagesUseCase>(
    // () => GetLanguagesUseCase(repository: sl()),
    // );
    // sl.registerLazySingleton<GetPrivateServicesUseCase>(
    // () => GetPrivateServicesUseCase(repository: sl()),
    // );
  }
}
