import 'package:exams/features/results/domain/entities/exam_result_entity.dart';
import 'package:exams/features/auth/presentation/reset_password/pages/reset_password_page.dart';
import 'package:exams/features/exam/domain/entities/exam_entity.dart';
import 'package:exams/features/exam/domain/entities/subject_entity.dart';
import 'package:exams/features/exam/presentation/cubit/exams_cubit.dart';
import 'package:exams/features/exam/presentation/cubit/exams_event.dart';
import 'package:exams/features/exam/presentation/pages/exam_details_page.dart';
import 'package:exams/features/exam/presentation/pages/main_page.dart';
import 'package:exams/features/exam/presentation/pages/subject_details_page.dart';
import 'package:exams/features/exam/presentation/pages/taps/explore_page.dart';
import 'package:exams/features/profile/presentation/pages/profile_page.dart';
import 'package:exams/features/results/presentation/pages/answers_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/di/di.dart';
import '../../features/auth/presentation/forgot_password/pages/forget_password_page.dart';
import '../../features/auth/presentation/login/pages/login_page.dart';
import '../../features/auth/presentation/signup/pages/signup_page.dart';
import '../../features/auth/presentation/verify_code/pages/verification_code_page.dart';
import '../../features/exam/presentation/pages/exam_score_page.dart';
import '../../features/exam/presentation/pages/exam_session_page.dart';
import '../../features/exam/presentation/pages/taps/results_page.dart';
import '../../features/results/presentation/cubit/exam_result_cubit.dart';
import 'route_names.dart';
import 'route_paths.dart';

GoRouter appRouter(String initialLocation) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        name: RouteNames.login,
        path: RoutePaths.login,
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        name: RouteNames.signup,
        path: RoutePaths.signup,
        builder: (_, __) => const SignupPage(),
      ),
      GoRoute(
        name: RouteNames.forgetPassword,
        path: RoutePaths.forgetPassword,
        builder: (_, __) => const ForgotPasswordPage(),
      ),
      GoRoute(
        name: RouteNames.emailVerification,
        path: RoutePaths.emailVerification,
        builder: (_, __) => const VerificationCodePage(),
      ),
      GoRoute(
        name: RouteNames.resetPassword,
        path: RoutePaths.resetPassword,
        builder: (_, __) => const ResetPasswordPage(),
      ),
      GoRoute(
        name: RouteNames.examDetails,
        path: RoutePaths.examDetails,
        builder: (context, state) {
          final exam = state.extra as ExamEntity;
          return ExamDetailsPage(exam: exam);
        },
      ),
      GoRoute(
        name: RouteNames.examSession,
        path: RoutePaths.examSession,
        builder: (context, state) {
          final exam = state.extra as ExamEntity;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    getIt<ExamsCubit>()
                      ..doEvent(GetQuestionsByExamsEvent(exam.id)),
              ),
              BlocProvider(create: (context) => getIt<ExamResultCubit>()),
            ],
            child: ExamSessionPage(exam: exam),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.examScore,
        builder: (context, state) {
          final result = state.extra as ExamResultEntity;

          return ExamScorePage(result: result);
        },
      ),
      GoRoute(
        name: RouteNames.answers,
        path: RoutePaths.answers,
        builder: (context, state) {
          final args = state.extra as ExamResultEntity;
          return AnswersPage(result: args);
        },
      ),
      GoRoute(
        name: RouteNames.subjectDetails,
        path: RoutePaths.subjectDetails,
        builder: (context, state) {
          final subject = state.extra as SubjectEntity;
          return BlocProvider(
            create: (_) =>
                getIt<ExamsCubit>()
                  ..doEvent(GetExamsBySubjectEvent(subject.id)),
            child: SubjectDetailsPage(subject: subject),
          );
        },
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => getIt<ExamsCubit>()..doEvent(GetSubjectsEvent()),
            child: MainPage(child: child),
          );
        },
        routes: [
          GoRoute(
            name: RouteNames.explore,
            path: RoutePaths.explore,
            builder: (_, __) => const ExplorePage(),
          ),
          GoRoute(
            name: RouteNames.results,
            path: RoutePaths.results,
            builder: (context, state) {
              return ResultsPage();
            },
          ),
          GoRoute(
            name: RouteNames.profile,
            path: RoutePaths.profile,
            builder: (_, __) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}
