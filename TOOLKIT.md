# 🎭 Getting Started with Flutter & Dart: Building a Mood Tracker App

## 1. Title & Objective

**Project:** Mood Tracker with Quote Generator - A Beginner's Guide to Flutter and Dart

**Technology Chosen:** Flutter (framework) with Dart (programming language)

**Why I Chose It:**
- Flutter is one of the fastest-growing frameworks for building cross-platform apps
- Single codebase works on iOS, Android, Web, and Desktop
- Dart is easy to learn with a syntax similar to other modern languages
- Hot reload makes development fast and fun
- Great for building beautiful, interactive UIs

**End Goal:**
Build a functional mood tracking app where users can:
- Select their current mood from emoji options
- Get an inspirational quote with each mood log
- Log moods with timestamps and quotes
- View a colorful timeline of their emotional journey
- Learn Flutter widgets, state management, lists, and Dart basics

---

## 2. Quick Summary of the Technology

### What is Flutter?
Flutter is an open-source UI framework created by Google for building natively compiled applications for mobile, web, and desktop from a single codebase. It uses the Dart programming language and provides a rich set of pre-built widgets.

### What is Dart?
Dart is a client-optimized programming language developed by Google. It's object-oriented, class-based, and designed for building fast apps on any platform. Dart compiles to native code for mobile and desktop, and to JavaScript for web.

### Where is it used?
- Mobile apps (iOS & Android): Google Ads, Alibaba, BMW
- Web applications: Progressive Web Apps (PWAs)
- Desktop applications: Windows, macOS, Linux
- Embedded devices

### Real-World Example:
Google's internal apps, the Stadia app, and many startups use Flutter because it allows them to build for multiple platforms with one team and one codebase, significantly reducing development time and costs.

---

## 3. System Requirements

### Operating System:
- ✅ macOS (10.14 or later)
- ✅ Windows (10 or later)
- ✅ Linux (64-bit)

### Required Tools:
1. **Flutter SDK** (3.0 or higher)
2. **Dart SDK** (comes bundled with Flutter)
3. **Code Editor:**
   - VS Code (recommended) with Flutter extension
   - OR Android Studio with Flutter plugin
4. **Chrome Browser** (for web testing)
5. **Git** (for version control)

### Optional (for mobile testing):
- Android Studio + Android Emulator
- Xcode (macOS only, for iOS)

---

## 4. Installation & Setup Instructions

### Step 1: Install Flutter SDK

**For macOS/Linux:**
```bash
# Download Flutter
cd ~/development
git clone https://github.com/flutter/flutter.git -b stable

# Add Flutter to PATH (add to ~/.zshrc or ~/.bashrc)
export PATH="$PATH:$HOME/development/flutter/bin"

# Verify installation
flutter doctor
```

**For Windows:**
1. Download Flutter SDK from https://docs.flutter.dev/get-started/install/windows
2. Extract to `C:\src\flutter`
3. Add `C:\src\flutter\bin` to PATH
4. Run `flutter doctor` in Command Prompt

### Step 2: Install VS Code Extensions
```bash
# Open VS Code
code --install-extension Dart-Code.flutter
code --install-extension Dart-Code.dart-code
```

### Step 3: Run Flutter Doctor
```bash
flutter doctor
```

This checks your environment and displays a report. Fix any issues it identifies.

### Step 4: Create the Project
```bash
# Create new Flutter project
flutter create mood_tracker
cd mood_tracker

# Test that it works
flutter run -d chrome
```

You should see a default Flutter counter app in your browser.

### Step 5: Replace with Mood Tracker Code

Replace the contents of `lib/main.dart` with the mood tracker code (provided in this repo).

Update `pubspec.yaml` with the intl dependency:
```yaml
dependencies:
  flutter:
    sdk: flutter
  intl: ^0.18.0
```

### Step 6: Get Dependencies
```bash
flutter pub get
```

### Step 7: Run the App
```bash
flutter run -d chrome
```

---

## 5. Minimal Working Example

### What the Example Does:
The Mood Tracker app demonstrates core Flutter concepts:
- **Stateful widgets** for managing changing data
- **Lists** for storing mood history and quotes
- **Custom widgets** for reusable UI components
- **Material Design** for beautiful, consistent UI
- **Date formatting** using the intl package
- **Random selection** for quote generation

### Key Code Sections:

**1. Main App Entry Point:**
```dart
void main() {
  runApp(const MoodTrackerApp());
}
```
Every Flutter app starts with `main()` which calls `runApp()`.

**2. Data Model:**
```dart
class MoodEntry {
  final String emoji;
  final String label;
  final DateTime timestamp;
  final String quote;
  
  MoodEntry({required this.emoji, required this.label, required this.timestamp, required this.quote});
}
```
Defines the structure for each mood log entry with an inspirational quote.

**3. State Management & Quote Generation:**
```dart
class _MoodTrackerHomeState extends State<MoodTrackerHome> {
  final List<MoodEntry> _moodHistory = [];
  final List<String> _quotes = ["Every moment is a fresh beginning.", ...];
  
  String _getRandomQuote() {
    return _quotes[DateTime.now().millisecondsSinceEpoch % _quotes.length];
  }
  
  void _logMood(String emoji, String label) {
    setState(() {
      _moodHistory.insert(0, MoodEntry(..., quote: _getRandomQuote()));
    });
  }
}
```
`setState()` tells Flutter to rebuild the UI when data changes. Random quote is generated using timestamp modulo.

**4. UI Layout:**
```dart
Column(
  children: [
    // Emoji picker at top
    Container(...),
    // Mood history list below
    Expanded(child: ListView.builder(...)),
  ],
)
```
Column arranges widgets vertically. ListView.builder efficiently creates scrollable lists.

### Expected Output:
- A purple-themed app with "Mood Tracker" title
- 6 emoji buttons (Happy, Sad, Angry, Tired, Cool, Anxious)
- Clicking an emoji adds it to the timeline below
- Each entry shows the emoji, label, timestamp, and an inspirational quote
- Quotes are displayed in a styled purple box with a thought bubble emoji
- Smooth animations and Material Design styling

---

## 6. AI Prompt Journal

### Prompt 1: Initial Setup
**Prompt:** "How do I install Flutter on macOS and create a new project?"

**AI Response Summary:**
The AI provided step-by-step installation instructions including downloading the SDK, adding to PATH, running flutter doctor, and creating a project with `flutter create`. It also mentioned installing VS Code extensions.

**Evaluation:** ⭐⭐⭐⭐⭐ Very helpful. The commands worked perfectly and flutter doctor helped identify missing dependencies.

---

### Prompt 2: Understanding State Management
**Prompt:** "Explain StatefulWidget vs StatelessWidget in Flutter with a simple example"

**AI Response Summary:**
StatelessWidget is for static UI that doesn't change. StatefulWidget is for dynamic UI that updates based on user interaction or data changes. Use `setState()` to trigger rebuilds.

**Evaluation:** ⭐⭐⭐⭐ Clear explanation. Helped me understand when to use each type.

---

### Prompt 3: Building the UI
**Prompt:** "How do I create a grid of clickable emoji buttons in Flutter?"

**AI Response Summary:**
Use `Wrap` widget with `InkWell` for tap detection. Wrap provides automatic spacing and wrapping. InkWell adds ripple effects on tap.

**Evaluation:** ⭐⭐⭐⭐⭐ Perfect solution. The Wrap widget was exactly what I needed for responsive emoji layout.

---

### Prompt 4: Date Formatting
**Prompt:** "How do I format DateTime in Flutter to show 'Jan 15, 2024 • 3:30 PM'?"

**AI Response Summary:**
Use the `intl` package with `DateFormat`. Add `intl: ^0.18.0` to pubspec.yaml, then use `DateFormat('MMM dd, yyyy • hh:mm a').format(dateTime)`.

**Evaluation:** ⭐⭐⭐⭐⭐ Worked immediately. The intl package is the standard solution for date formatting.

---

### Prompt 5: Adding Quote Generator
**Prompt:** "How do I add a random quote generator to my Flutter app?"

**AI Response Summary:**
Create a list of quotes and use a random selection method. Can use `Random().nextInt()` or timestamp modulo for pseudo-random selection. Display the quote in a styled container.

**Evaluation:** ⭐⭐⭐⭐⭐ Simple and effective. Using timestamp modulo was clever and doesn't require importing dart:math.

---

### Prompt 6: Troubleshooting
**Prompt:** "Flutter error: 'setState() called after dispose()' - how do I fix this?"

**AI Response Summary:**
This happens when setState is called after the widget is removed. Add a check: `if (mounted) setState(() {...})` to prevent calling setState on disposed widgets.

**Evaluation:** ⭐⭐⭐⭐ Good explanation, though I didn't encounter this issue in my simple app.

---

## 7. Common Issues & Fixes

### Issue 1: Flutter command not found
**Error:**
```
zsh: command not found: flutter
```

**Solution:**
Flutter isn't in your PATH. Add this to `~/.zshrc`:
```bash
export PATH="$PATH:$HOME/development/flutter/bin"
```
Then run `source ~/.zshrc` or restart terminal.

**Reference:** https://docs.flutter.dev/get-started/install/macos#update-your-path

---

### Issue 2: "Waiting for another flutter command to release the startup lock"
**Error:**
Flutter hangs during `flutter pub get` or other commands.

**Solution:**
```bash
# Delete the lock file
rm ~/development/flutter/bin/cache/lockfile

# Or kill all Flutter processes
killall -9 dart
```

**Reference:** https://stackoverflow.com/questions/51679269/

---

### Issue 3: Hot reload not working
**Problem:**
Changes to code don't appear when pressing 'r' in terminal.

**Solution:**
- Make sure you're editing the correct file
- Try hot restart with 'R' (capital R)
- Stop and restart with `flutter run`
- Check for syntax errors in your code

---

### Issue 4: "Target of URI doesn't exist: 'package:intl/intl.dart'"
**Error:**
Import statement shows error after adding intl package.

**Solution:**
```bash
# Run pub get to download dependencies
flutter pub get

# If still not working, clean and get
flutter clean
flutter pub get
```

---

### Issue 5: App doesn't run in Chrome
**Error:**
"No supported devices connected"

**Solution:**
```bash
# Enable web support
flutter config --enable-web

# List available devices
flutter devices

# Run specifically on Chrome
flutter run -d chrome
```

---

## 8. References

### Official Documentation
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Widget Catalog](https://docs.flutter.dev/development/ui/widgets)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

### Video Tutorials
- [Flutter in 100 Seconds](https://www.youtube.com/watch?v=lHhRhPV--G0) - Fireship
- [Flutter Course for Beginners](https://www.youtube.com/watch?v=VPvVD8t02U8) - freeCodeCamp
- [Flutter Widget of the Week](https://www.youtube.com/playlist?list=PLjxrf2q8roU23XGwz3Km7sQZFTdB996iG) - Flutter Team

### Helpful Blog Posts
- [Flutter State Management Guide](https://docs.flutter.dev/development/data-and-backend/state-mgmt/intro)
- [Understanding Flutter's Build Method](https://medium.com/flutter-community/flutter-what-are-widgets-renderobjects-and-elements-630a57d05208)
- [Flutter Best Practices](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)

### Community Resources
- [Flutter Community on Reddit](https://www.reddit.com/r/FlutterDev/)
- [Flutter Discord](https://discord.gg/flutter)
- [Stack Overflow - Flutter Tag](https://stackoverflow.com/questions/tagged/flutter)

---

## 9. Learning Reflections

### What I Learned:
1. **Dart Syntax:** Similar to JavaScript/Java but with strong typing and null safety
2. **Widget Tree:** Everything in Flutter is a widget - understanding composition is key
3. **State Management:** setState() is simple for small apps, but larger apps need more robust solutions
4. **Hot Reload:** Game-changer for development speed - see changes instantly
5. **Material Design:** Flutter's built-in widgets make beautiful UIs easy
6. **Lists & Random Selection:** Working with collections and generating random content

### Challenges Faced:
- Understanding when to use StatefulWidget vs StatelessWidget
- Getting used to Dart's null safety syntax (`?`, `!`, `??`)
- Learning the widget tree structure and nesting
- Styling nested containers and cards properly

### How AI Helped:
- Quickly answered syntax questions without digging through docs
- Provided working code examples I could modify
- Helped troubleshoot errors with specific solutions
- Explained concepts in beginner-friendly language
- Suggested the timestamp modulo trick for random quote selection

### Next Steps:
- Add data persistence (save moods to local storage)
- Implement mood statistics (charts showing mood patterns)
- Add mood notes (let users write why they feel that way)
- Fetch quotes from an API instead of hardcoded list
- Learn more advanced state management (Provider, Riverpod, or Bloc)

---

## 10. Project Statistics

- **Lines of Code:** ~250
- **Time to Build:** ~4-5 hours (including learning)
- **Widgets Used:** 15+
- **Quotes Available:** 20 inspirational quotes
- **Dependencies:** 2 (flutter, intl)
- **Platforms Tested:** Web (Chrome)

---

**Built with ❤️ as part of Moringa AI Capstone Project**
