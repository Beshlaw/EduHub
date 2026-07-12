part of 'dashboard_cubit.dart';

sealed class DashboardState {}

final class DashboardLoading extends DashboardState {}

final class DashboardLoaded extends DashboardState {
  final Data data;

  DashboardLoaded({required this.data});
}

final class DashboardError extends DashboardState {
  final String message;

  DashboardError({required this.message});
}
