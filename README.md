# 🃏 JokéDex

JokéDex is a **Flutter-based humor companion app** that lets users collect, manage, and quiz themselves on jokes!

---

## 🌟 Features

- 🧠 **Add and manage jokes**  
  Add your own jokes with a question–answer format and save them locally.

- ❤️ **Favorite jokes**  
  Mark your favorite jokes and filter to view only them.

- 📊 **Accuracy tracking**  
  Each joke tracks quiz performance statistics — total attempts and accuracy rate.

- 🎯 **Quiz mode**  
  Test yourself on your stored jokes and see how well you remember the punchlines.

---

## 🛠️ Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **Local storage:** Custom `JokeStorageService` using local persistence
- **State management:** Stateful Widgets
- **Platform Support:** iOS, Android, Web, macOS, Windows, and Linux

---

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/noonx/JokeDex.git
cd JokeDex
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the app
```bash
flutter run
```

---

## 📱 Screenshots

**Home Page**

<img src="assets/screenshots/home_page.png" alt="Home Page" width="300"/>

**Quiz Page**

<img src="assets/screenshots/quiz_page.png" alt="Quiz Page" width="300"/>

---

## 📂 Project Structure

```
lib/
 ├── main.dart
 ├── models/
 │    └── joke.dart
 ├── screens/
 │    ├── home_page.dart
 │    └── quiz_page.dart
 ├── services/
 │    └── joke_storage_service.dart
assets/
 ├── images/
 ├── icon/
 └── loading/
```

---

## 🪄 Fun Fact

Try tapping the ❤️ icon and a cute thing 10 times quickly — you might encounter something *psychic*.

---

## Author
Developed by [noonx]

GitHub: [https://github.com/noonx](https://github.com/noonx)  
Contact: jjaewoo27@aischennai.org