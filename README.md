# Movieee - Flutter Movie Search App

A simple and sleek movie search application built with Flutter. Users can search for movies by title and browse the results displayed in a grid. The app also loads a random selection of movies on startup to welcome the user.

 

## 🎬 Features

* **Movie Search:** Search for any movie by its title using the OMDb API.
* **Dynamic Grid Layout:** View movie results (poster and title) in a responsive grid.
* **Random Movies on Start:** Loads a random search term on `initState` to populate the screen.
* **State Management:** Gracefully handles loading and error states with a clean UI.
* **Dark Mode UI:** A custom-styled dark theme for a modern look and feel.

## 🛠️ Technologies Used

* **Flutter:** The UI toolkit for building the application.
* **Dart:** The programming language for Flutter.
* **[http](https://pub.dev/packages/http):** For making HTTP requests to the OMDb API.
* **[flutter\_dotenv](https://pub.dev/packages/flutter_dotenv):** For securely managing the OMDb API key.
* **[OMDb API](http://www.omdbapi.com/):** The data source for all movie information.

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

* Flutter SDK (version 3.x.x or higher)
* A code editor (like VS Code or Android Studio)
* An API key from [OMDb API](http://www.omdbapi.com/)

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/tausifkhan89/SearchForMovie.git
    ```
2.  **Navigate to the project directory:**
    ```bash
    cd SearchForMovie
    ```
3.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

### ⚙️ Configuration

This project requires an API key and some asset setup to run.

#### 1. API Key

The app uses `flutter_dotenv` to load your API key from a `.env` file.

1.  Get your free API key from [http://www.omdbapi.com/apikey.aspx](http://www.omdbapi.com/apikey.aspx).
2.  Create a file named `.env` in the **root** of your project directory.
3.  Add your API key to this file like so:
    ```
    OMDB_API_KEY=YOUR_ACTUAL_API_KEY
    ```

#### 2. Assets

The app uses a `.env` file and a profile image (`images/profile.jpg`). You must declare these in your `pubspec.yaml` file.

1.  Make sure you have a profile image at `images/profile.jpg` or change the path in the `HomeScreen` code to your own image.
2.  Add the `assets` section to your `pubspec.yaml` file:

    ```yaml
    flutter:
      uses-material-design: true

      assets:
        - .env
        - images/profile.jpg
    ```

### Run the App

You are now ready to run the app on your emulator or physical device.

```bash
flutter run
