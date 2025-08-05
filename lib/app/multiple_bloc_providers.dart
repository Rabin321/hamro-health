import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamrohealth/cubit/get_all_chart_data/get_all_chart_data_cubit.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:hamrohealth/cubit/get_user_data/get_user_data_cubit.dart';
import 'package:hamrohealth/cubit/login/login_cubit.dart';
import 'package:hamrohealth/cubit/medical_report/medical_report_cubit.dart';
import 'package:hamrohealth/cubit/post_chat_cubit/post_chat_cubit.dart';
import 'package:hamrohealth/cubit/recent_updates/recent_updates_cubit.dart';
import 'package:hamrohealth/services/get_all_chart_data_service.dart';
import 'package:hamrohealth/services/get_child_profile_service.dart';
import 'package:hamrohealth/services/get_user_data_service.dart';
import 'package:hamrohealth/services/login_service.dart';
import 'package:hamrohealth/services/medical_report_service.dart';
import 'package:hamrohealth/services/post_chat_service.dart';
import 'package:hamrohealth/services/recent_updates_service.dart';

class MultipleBlocProviders extends StatelessWidget {
  const MultipleBlocProviders({super.key, required Widget child})
      : _child = child;
  final Widget _child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
          create: (context) => LoginCubit(LoginService()),
        ),
        BlocProvider<GetUserDataCubit>(
          create: (context) => GetUserDataCubit(GetUserDataService()),
        ),
        BlocProvider<RecentUpdatesCubit>(
          create: (context) => RecentUpdatesCubit(RecentUpdatesService()),
        ),
        BlocProvider<GetChildProfileCubit>(
          create: (context) => GetChildProfileCubit(GetChildProfileService()),
        ),
        BlocProvider<MedicalReportCubit>(
          create: (context) => MedicalReportCubit(MedicalReportService()),
        ),
        BlocProvider<PostChatCubit>(
          create: (context) => PostChatCubit(PostChatService()),
        ),
        BlocProvider<GetAllChildDataCubit>(
          create: (context) => GetAllChildDataCubit(GetAllChildDataService()),
        ),
      ],
      child: _child,
    );
  }
}
