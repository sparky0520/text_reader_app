import 'package:flutter/material.dart';

void main() {
  runApp(const TextReaderApp());
}

class TextReaderApp extends StatefulWidget {
  const TextReaderApp({super.key});

  @override
  State<TextReaderApp> createState() => _TextReaderAppState();
}

class _TextReaderAppState extends State<TextReaderApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text Reader',
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: Colors.black87,
          secondary: Colors.black87,
          surface: Colors.white,
          error: Colors.black87,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.black87,
          onError: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
          bodyLarge: TextStyle(color: Colors.black87),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.white,
          surface: Color(0xFF1a1a1a),
          error: Colors.white,
          onPrimary: Color(0xFF1a1a1a),
          onSecondary: Color(0xFF1a1a1a),
          onSurface: Colors.white,
          onError: Color(0xFF1a1a1a),
        ),
        scaffoldBackgroundColor: Color(0xFF1a1a1a),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1a1a1a),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          bodyLarge: TextStyle(color: Colors.white),
        ),
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: TextReaderHome(
        isDarkMode: _isDarkMode,
        onThemeToggle: () {
          setState(() {
            _isDarkMode = !_isDarkMode;
          });
        },
      ),
    );
  }
}

class TextReaderHome extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const TextReaderHome({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<TextReaderHome> createState() => _TextReaderHomeState();
}

class _TextReaderHomeState extends State<TextReaderHome> {
  final TextEditingController _textController = TextEditingController();
  bool _isReading = false;
  double _fontSize = 16.0;
  double _lineHeight = 1.5;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _toggleReadingMode() {
    setState(() {
      _isReading = !_isReading;
    });
  }

  void _increaseFontSize() {
    setState(() {
      if (_fontSize < 32.0) {
        _fontSize += 2.0;
      }
    });
  }

  void _decreaseFontSize() {
    setState(() {
      if (_fontSize > 12.0) {
        _fontSize -= 2.0;
      }
    });
  }

  void _increaseLineHeight() {
    setState(() {
      if (_lineHeight < 2.5) {
        _lineHeight += 0.2;
      }
    });
  }

  void _decreaseLineHeight() {
    setState(() {
      if (_lineHeight > 1.0) {
        _lineHeight -= 0.2;
      }
    });
  }

  void _clearText() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear Text'),
          content: const Text('Are you sure you want to clear all text?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _textController.clear();
                });
                Navigator.of(context).pop();
              },
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final backgroundColor = isDark ? const Color(0xFF1a1a1a) : Colors.white;
    final surfaceColor = isDark ? const Color(0xFF2a2a2a) : const Color(0xFFF5F5F5);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Text Reader'),
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: textColor,
            ),
            onPressed: widget.onThemeToggle,
            tooltip: widget.isDarkMode ? 'Light Mode' : 'Dark Mode',
          ),
        ],
      ),
      body: _isReading ? _buildReadingView(textColor, backgroundColor) : _buildEditingView(textColor, surfaceColor),
    );
  }

  Widget _buildEditingView(Color textColor, Color surfaceColor) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: TextField(
              controller: _textController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: 'Paste or type your text here...',
                hintStyle: TextStyle(color: textColor.withValues(alpha: 0.5)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16.0),
              ),
              style: TextStyle(
                color: textColor,
                fontSize: 16.0,
                height: 1.6,
              ),
            ),
          ),
        ),
        Container(
          color: surfaceColor,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _textController.text.isEmpty ? null : _toggleReadingMode,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Read'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: textColor,
                  foregroundColor: Theme.of(context).scaffoldBackgroundColor,
                  disabledBackgroundColor: textColor.withValues(alpha: 0.3),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _textController.text.isEmpty ? null : _clearText,
                icon: const Icon(Icons.delete),
                label: const Text('Clear'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: textColor,
                  foregroundColor: Theme.of(context).scaffoldBackgroundColor,
                  disabledBackgroundColor: textColor.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReadingView(Color textColor, Color backgroundColor) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: backgroundColor,
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Text(
                _textController.text,
                style: TextStyle(
                  color: textColor,
                  fontSize: _fontSize,
                  height: _lineHeight,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
        Container(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF2a2a2a)
              : const Color(0xFFF5F5F5),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.text_decrease),
                    onPressed: _decreaseFontSize,
                    tooltip: 'Decrease Font Size',
                  ),
                  Text(
                    _fontSize.toStringAsFixed(0),
                    style: TextStyle(color: textColor, fontSize: 14.0),
                  ),
                  IconButton(
                    icon: const Icon(Icons.text_increase),
                    onPressed: _increaseFontSize,
                    tooltip: 'Increase Font Size',
                  ),
                  const SizedBox(width: 16.0),
                  IconButton(
                    icon: const Icon(Icons.unfold_less),
                    onPressed: _decreaseLineHeight,
                    tooltip: 'Decrease Line Height',
                  ),
                  Text(
                    _lineHeight.toStringAsFixed(1),
                    style: TextStyle(color: textColor, fontSize: 14.0),
                  ),
                  IconButton(
                    icon: const Icon(Icons.unfold_more),
                    onPressed: _increaseLineHeight,
                    tooltip: 'Increase Line Height',
                  ),
                ],
              ),
              const SizedBox(height: 8.0),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _toggleReadingMode,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: textColor,
                    foregroundColor: Theme.of(context).scaffoldBackgroundColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
