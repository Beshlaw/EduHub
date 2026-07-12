part of 'profile_data_cubit.dart';

sealed class ProfileDataState {}

final class ProfileDataLoaded extends ProfileDataState {
  final Data data;

  ProfileDataLoaded({required this.data});
}

final class ProfileDataLoading extends ProfileDataState {}

final class ProfileDataError extends ProfileDataState {
  final String message;

  ProfileDataError({required this.message});
}
