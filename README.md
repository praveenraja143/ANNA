# 🤖 A.N.N.A. — Advanced Neural Network Assistant

> **"The suit and I are one" — Tony Stark**  
> **"ANNA and my phone are one" — You 😎**

A.N.N.A. is a premium, mobile-first, J.A.R.V.I.S.-style personal AI assistant built for Android (Flutter) with a powerful Python cloud brain (FastAPI + Google Gemini). ANNA speaks in Tanglish (Tamil + English) and is designed to completely automate and control your phone!

---

## 🚀 What We've Built So Far (Phase 1)

**Phase 1: App Foundation & Core Setup** is 100% COMPLETE! ✅

Here is a summary of absolutely everything that has been set up from scratch:

### 1. 🛠️ Development Environment & Tools
* **Python 3.10+**: Verified and used for the backend server.
* **Flutter SDK**: Downloaded and set up directly inside `d:\ANNA\flutter_sdk` to build the Android app.
* **Git**: Used for fetching the Flutter stable branch.

### 2. 🧠 Cloud Brain: Python FastAPI Server (`d:\ANNA\anna_server`)
The entire AI engine and API server have been built:
* **`main.py`**: The FastAPI entry point with CORS, logging (Loguru), and proper server initialization.
* **`config.py`**: Contains ANNA's personality system prompt (Tanglish, "Boss" greeting, witty responses, Iron Man theme).
* **`.env`**: Secure storage for your Google Gemini API Key.
* **`requirements.txt`**: Installed dependencies (`fastapi`, `uvicorn`, `google-generativeai`, `loguru`, etc.).
* **`ai/llm_engine.py`**: The core LLM integration using Gemini 2.0 Flash. It handles context-aware prompting, conversation history, extracting phone action commands from the AI, and an offline fallback mode.
* **`ai/intent_classifier.py`**: A custom NLP classifier that maps what you type to specific phone actions (e.g., "call amma" -> `make_call` intent).
* **`api/chat.py`**: The API endpoint (`/api/chat/send`) that connects the Flutter app to the Gemini brain.

### 3. 📱 Mobile App: Flutter Application (`d:\ANNA\anna_app`)
A beautiful, Iron Man-themed mobile app to interact with ANNA:
* **`pubspec.yaml`**: Configured with all necessary UI/Network packages (`google_fonts`, `flutter_animate`, `provider`, `http`...).
* **Android Permissions**: `AndroidManifest.xml` was updated to include full Internet and Network State permissions.
* **`lib/main.dart`**: App entry point fixing portrait orientation and transparent status bars.
* **`lib/core/theme.dart`**: Complete **Iron Man Dark Theme** — Deep blue/cyan/red palette, glow effects, Glassmorphic cards, and premium Outfit typography.
* **`lib/core/constants.dart`**: Server IP addresses and configuration.
* **`lib/models/message.dart`**: Data model for handling Chat UI messages and phone commands.
* **`lib/services/ai_service.dart`**: Connects the phone to the FastAPI server.
* **`lib/providers/chat_provider.dart`**: State management managing live chat logic, server health checks, and loading states.
* **`lib/widgets/chat_bubble.dart`**: Stunning chat bubbles with typing animations, pulsing glow avatars, and timestamps.
* **`lib/screens/home_screen.dart`**: The J.A.R.V.I.S. Dashboard! Features an animated pulsing ANNA reactor avatar, typewriter welcome text, quick action grid, and live server status cards.
* **`lib/screens/chat_screen.dart`**: The main interface to chat with ANNA, featuring auto-scroll, beautiful input fields, and an online/offline server indicator.

---

## 🏃 How to Run the Project (Phase 1)

Because ANNA represents a massive 2-part architecture (Server + Phone App), you need to run both to bring her to life.

### 🔌 Step 1: Start the A.N.N.A. Brain (Backend Server)
1. Open a terminal.
2. Navigate to your server folder:
   ```cmd
   cd d:\ANNA\anna_server
   ```
3. Add your Gemini API key:
   * Open `d:\ANNA\anna_server\.env`
   * Replace `your_gemini_api_key_here` with a real key from [Google AI Studio](https://aistudio.google.com/apikey).
4. Run the server:
   ```cmd
   python main.py
   ```
*(You will see the glorious Loguru terminal output: `✅ ANNA is ALIVE! Sollunga boss! 😎`)*

### 📱 Step 2: Run the A.N.N.A. Mobile App
1. Connect your Android phone via USB (Turn on USB Debugging) OR open an Android Emulator.
2. Open a **new** terminal window.
3. Configure the Flutter path and navigate to the app:
   ```cmd
   set PATH=d:\ANNA\flutter_sdk\bin;%PATH%
   cd d:\ANNA\anna_app
   ```
4. Run the app:
   ```cmd
   flutter run
   ```

*(The app will launch on your phone. Tap the "Chat with ANNA" button and send a message. ANNA will respond in Tanglish using your Python server!)*

---

## 🔮 What's Next? (Phase 2 & Beyond)

* **Phase 2 (Voice Interface):** We will implement Speech-to-Text (STT), Text-to-Speech (TTS) natural voices, and the continuous background listener for the "Hey ANNA" wake word.
* **Phase 3 (Phone Control):** We will wire up the intents to actually control the phone logic (make calls, send SMS, read notifications, toggle flashlight, etc.).
* **Phase 4-10:** Contacts, Calendar, Smart AI multi-step Agents, WearOS integration, and Smart Home automation!

> *"You know who I am... I'm ANNA."* 🤖
