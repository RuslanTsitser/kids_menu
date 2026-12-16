import 'mock_defaults.dart';

// На Android стартуем с запрета, чтобы сразу видеть оба состояния сканера.
const mockDefaultsAndroid = MockDefaults(cameraGranted: false);
