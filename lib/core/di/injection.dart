import 'package:aura_mobile/features/auth/data/services/auth_service_impl.dart';
import 'package:aura_mobile/features/auth/domain/services/auth_service.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

Future<void> init(SupabaseClient supabaseClient) async {
  // Services
  sl.registerLazySingleton<AuthService>(
    () => AuthServiceImpl(supabaseClient),
  );

  // Repositories

  // Controllers (if using with GetIt, though GetX has its own dependency injection)
}
