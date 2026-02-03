<div align="center">

  <img src="assets/icon.png" alt="logo" width="120" height="120" />

# StudyCards

**A Cross-Platform Digital Flashcard Application**

  <p>
    <a href="#-features">Features</a> •
    <a href="#-tech-stack">Tech Stack</a> •
    <a href="#-getting-started">Getting Started</a> •
    <a href="#-usage">Usage</a>
  </p>
</div>

---

## 📖 About The Project

**StudyCards** is a modern, cross-platform mobile and desktop application designed to make studying efficient and engaging. Built with Flutter and powered by Firebase, it allows users to join classes, access lesson-specific flashcards, and track their favorite questions.

Whether you are on the go with your **Android** phone or studying at your desk on **Windows**, StudyCards provides a seamless experience with synchronized data.

## 🚀 Features

### Core Functionality
* **📚 Multi-Class Support:** Join different study groups using unique class codes.
* **🔄 Real-time Sync:** All data (cards, lessons, favorites) is stored in Cloud Firestore.
* **🎴 Flashcard Interface:**
    * **Flip Animation:** Tap to reveal answers.
    * **Swipe Gestures:** Swipe right/left to navigate between cards (Tinder-like experience).
    * **Rich Content:** Supports multi-line text with automatic formatting for definitions, synonyms, and examples.
* **❤️ Favorites System:** Save difficult cards to your personal "Favorites" list for later review.
* **🌙 Dark/Light Mode:** Toggle between themes for comfortable reading in any lighting.

### Platform Specifics
* **📱 Mobile (Android):** optimized touch controls and swipe gestures.
* **💻 Desktop (Windows):** * Full keyboard support (Arrow keys to navigate, Space to flip).
    * Mouse drag support for card swiping.

### Admin / Developer Tools
* **Bulk Upload (Data Seeder):** Hidden admin menu to upload hundreds of cards (JSON format) instantly to Firestore.

## 🛠 Tech Stack

* **Framework:** [Flutter](https://flutter.dev/) (Dart)
* **Backend:** [Firebase Firestore](https://firebase.google.com/products/firestore)
* **State Management:** `Provider`
* **Key Packages:**
    * `firebase_core`, `cloud_firestore`: Backend integration.
    * `card_swiper`: For the swipeable card deck.
    * `flip_card`: For the 3D card flip animation.
    * `shared_preferences`: For local storage (theme persistence).
    * `google_fonts`: For typography.
    * `flutter_launcher_icons`: For app icon generation.

## 📸 Screenshots
![Ekran görüntüsü 2026-02-02 154741.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-02%20154741.png)
![Ekran görüntüsü 2026-02-03 095507.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-03%20095507.png)
![Ekran görüntüsü 2026-02-03 095525.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-03%20095525.png)
![Ekran görüntüsü 2026-02-03 095545.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-03%20095545.png)
![Ekran görüntüsü 2026-02-03 095622.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-03%20095622.png)
![Ekran görüntüsü 2026-02-03 095637.png](assets/screenshots/Ekran%20g%C3%B6r%C3%BCnt%C3%BCs%C3%BC%202026-02-03%20095637.png)

## 🏁 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

* [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
* [Visual Studio 2022](https://visualstudio.microsoft.com/) (with C++ workload) for Windows development.
* An Android Device or Emulator.

### Installation

1.  **Clone the repo**
    ```bash
    git clone [https://github.com/GulceYurtseven/StudyCards.git](https://github.com/GulceYurtseven/StudyCards.git)
    cd StudyCards
    ```

2.  **Install dependencies**
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration**
    * **Android:** Place your `google-services.json` file in `android/app/`.
    * **Windows:** Update `lib/main.dart` with your web-app credentials inside the `Platform.isWindows` check.

4.  **Run the app**
    * For Android:
        ```bash
        flutter run
        ```
    * For Windows:
        ```bash
        flutter run -d windows
        ```

## 🎮 Usage

### Mobile Controls
* **Tap:** Flip the card to see the answer.
* **Swipe Left/Right:** Go to the next or previous card.
* **Heart Icon:** Add/Remove card to Favorites.

### Windows Keyboard Shortcuts
| Key | Action |
| :--- | :--- |
| **Right Arrow (➡️)** | Next Card |
| **Left Arrow (⬅️)** | Previous Card |
| **Spacebar** | Flip Card |

## 🤝 Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## 📝 License

Distributed under the MIT License. See `LICENSE` for more information.

## 📧 Contact

**Mehmet** - Software Development Specialist

Project Link: [https://github.com/GulceYurtseven/StudyCards](https://github.com/GulceYurtseven/StudyCards)