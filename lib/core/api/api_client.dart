import '../../shared/models/ticket_model.dart';
import 'mock_api.dart';

/// Thin facade over [MockApi]. Swap [MockApi] for a real Dio client here
/// when the backend is ready — callers don't change.
abstract class ApiClient {
  Future<void> register(String email, String displayName);
  Future<TicketModel> verify(String email, String otp);
}

class _MockApiClient implements ApiClient {
  const _MockApiClient();

  @override
  Future<void> register(String email, String displayName) =>
      MockApi.register(email, displayName);

  @override
  Future<TicketModel> verify(String email, String otp) =>
      MockApi.verify(email, otp);
}

// Singleton used throughout the app
const ApiClient apiClient = _MockApiClient();
