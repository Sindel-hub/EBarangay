import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/tts_service.dart';

class AccessibilityProvider with ChangeNotifier {
  double _fontSize = 16.0;
  bool _highContrast = false;
  bool _textToSpeech = false;
  final TtsService _ttsService = TtsService();

  double get fontSize => _fontSize;
  bool get highContrast => _highContrast;
  bool get textToSpeech => _textToSpeech;

  AccessibilityProvider() {
    _loadPreferences();
    _ttsService.initialize();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _fontSize = prefs.getDouble('fontSize') ?? 16.0;
    _highContrast = prefs.getBool('highContrast') ?? false;
    _textToSpeech = prefs.getBool('textToSpeech') ?? false;
    _ttsService.setEnabled(_textToSpeech);
    notifyListeners();
  }

  Future<void> setFontSize(double size) async {
    _fontSize = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('fontSize', size);
    notifyListeners();
  }

  Future<void> toggleHighContrast() async {
    _highContrast = !_highContrast;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('highContrast', _highContrast);
    notifyListeners();
  }

  Future<void> toggleTextToSpeech() async {
    _textToSpeech = !_textToSpeech;
    _ttsService.setEnabled(_textToSpeech);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('textToSpeech', _textToSpeech);
    notifyListeners();
  }

  Future<void> speak(String text) async {
    await _ttsService.speak(text);
  }
}
