# Focus App

Focus App is a simple iOS application designed to help users manage their focus time using the **Pomodoro Technique**.

The app provides several timer modes, including **Focus**, **Break**, and **Long Break**. Users can choose an activity and start a focus session based on their preferred mode.

## Features

* Focus timer
* Focus mode for 25 minutes
* Break mode for 5 minutes
* Long Break mode for 15 minutes
* Start, Pause, and Reset controls
* Different timer modes
* Streak tracking
* Statistics page to monitor focus activity

## App Flow

```text id="z51slo"
Set Focus Session
        ↓
Choose a Mode
        ↓
Start the Timer
        ↓
Focus / Break / Long Break
```

## Technologies

This project was built using:

* Swift
* SwiftUI
* Combine

## Project Structure

```text id="x7unvc"
FocusApp/
│
├── FocusAppApp.swift
├── ContentView.swift
│
├── Screen/
│   ├── FirstScreen.swift
│   └── SecondScreen.swift
│
└── Assets.xcassets/
```

## Main Pages

### Timer

This page allows users to set up and run their focus sessions. Users can choose between Focus, Break, and Long Break modes and control the timer.

### Statistics

This page displays information about the user's focus activity, including:

* Streak
* Total Focus Time
* Total Break Time
* Total Long Break Time

## How to Run

1. Clone this repository:

```bash id="z0j5bb"
git clone <repository-url>
```

2. Open the project using Xcode.

3. Run the application on an iOS Simulator or a physical device.

## Author

This project was created as a learning project for iOS application development using Swift and SwiftUI.
