# 🎞️ iOS-GIF-Selector

A simple SwiftUI app that lets you search for animated GIFs using **GIPHY** and **KLIPY** APIs, switching between providers with a single tap.

---

## ✨ Features

- 🔍 Search GIFs by keyword
- 🔄 Switch between **GIPHY** and **KLIPY** providers
- 🎬 Animated GIF rendering with [SDWebImageSwiftUI](https://github.com/SDWebImage/SDWebImageSwiftUI)
- ⚡ Modern SwiftUI with `@Observable` (iOS 17+)
- 🔐 API keys stored in `.env` (git-ignored)

---

## 📁 Project Structure

```
iOS-GIF-Selector/
├── Model/
│   └── GIFItem.swift              # Shared GIF model
├── Provider/
│   ├── GIFProvider.swift          # Provider protocol
│   ├── GiphyProvider.swift        # GIPHY API integration
│   └── KlipyProvider.swift        # KLIPY API integration
├── ViewModel/
│   └── GIFViewModel.swift         # Search logic & state
├── ContentView.swift              # Main UI
├── Env.swift                      # .env file reader
├── iOS_GIF_SelectorApp.swift      # App entry point
├── .env                           # API keys (git-ignored)
```

---

## 🚀 Getting Started

### 1. Clone the repo

```bash
git clone https://github.com/your-username/iOS-GIF-Selector.git
cd iOS-GIF-Selector
```

### 2. Add API keys

Copy the example environment file and fill in your keys:

```bash
cp iOS-GIF-Selector/.env.example iOS-GIF-Selector/.env
```

Edit `.env` with your API keys:

```env
GIPHY_API_KEY=your_giphy_api_key_here
KLIPY_API_KEY=your_klipy_api_key_here
```

> **Where to get keys:**
> - GIPHY: [developers.giphy.com](https://developers.giphy.com/)
> - KLIPY: [klipy.com/developers](https://klipy.com/developers)

### 3. Add `.env` to the Xcode project

The `.env` file must be included in the app bundle so the app can read it at runtime:

1. Open the project in Xcode
2. Drag the `.env` file into the **iOS-GIF-Selector** group in the project navigator
3. Make sure **"Copy items if needed"** is unchecked (it's already in place)
4. Ensure the **target** `iOS-GIF-Selector` is checked

### 4. Add SDWebImageSwiftUI package

1. In Xcode: **File → Add Package Dependencies**
2. Paste: `https://github.com/SDWebImage/SDWebImageSwiftUI`
3. Select the latest version and add to `iOS-GIF-Selector` target

### 5. Build & Run

Select a simulator (iPhone 16 recommended) and press `Cmd + R`.

---

## 🔑 API Keys Security

- API keys are stored in `.env` which is **git-ignored**
- The `.env.example` file is committed as a template
- Keys are loaded at runtime via the `Env` helper (`Env.swift`)
- Never commit real API keys to version control

---

## 🛠️ Tech Stack

| Tech | Usage |
|---|---|
| **SwiftUI** | UI framework |
| **@Observable** | State management (iOS 17+) |
| **SDWebImageSwiftUI** | Animated GIF rendering |
| **GIPHY API** | GIF search provider |
| **KLIPY API** | GIF search provider |
| **async/await** | Networking |

---

## 📋 Requirements

- Xcode 15+
- iOS 17+
- Swift 5.9+
# GIF-Selector
