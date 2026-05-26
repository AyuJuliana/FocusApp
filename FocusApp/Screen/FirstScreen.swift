import SwiftUI
import Combine

//Emoji Asset

enum AppEmoji: String {
    case fire      = "fire"
    case focus     = "focus"
    case breakTime = "break"
    case longBreak = "longbreak"
    case noted     = "noted"
}

struct FirstScreen: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {
                    FocusHeaderRow()
                    StreakSection()
                    SessionSetup()
                    TimerView()
                }
                .padding()
            }
        }
    }
}

struct FocusHeaderRow: View {
    var body: some View {
        HStack {
            Spacer()
            HStack(spacing: 8) {
                Text("Focus App")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Image(AppEmoji.focus.rawValue)
                    .resizable()
                    .frame(width: 24, height: 24)
            }
            Spacer()
        }
    }
}


struct StreakSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Streak")
                .font(.headline)
                .foregroundColor(.white)
            HStack(spacing: 15) {
                ForEach(1...5, id: \.self) { day in
                    VStack(spacing: 10) {
                        Circle()
                            .fill(.gray.opacity(day == 1 ? 0.4 : 0.2))
                            .frame(width: 60, height: 60)
                            .overlay(
                                Image(AppEmoji.fire.rawValue)
                                    .resizable()
                                    .frame(width: 28, height: 28)
                                    .grayscale(day == 1 ? 0 : 1)
                            )
                        Text("Day \(day)")
                            .font(.caption2)
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
}


struct SessionSetup: View {
    @State private var showSessionPopup = false

    var body: some View {
        VStack {
            HStack {
                Image(AppEmoji.noted.rawValue)
                    .resizable()
                    .frame(width: 24, height: 24)

                VStack(alignment: .leading, spacing: 5) {
                    Text("What do you want to focus on?")
                        .font(.headline)
                        .foregroundColor(.white)
                    Text("Tap to set your focus")
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.white.opacity(0.08))
            .cornerRadius(25)
            .onTapGesture {
                showSessionPopup = true
            }
        }
        .sheet(isPresented: $showSessionPopup) {
            SessionPopup(showPopup: $showSessionPopup)
        }
    }
}


struct SessionPopup: View {
    @Binding var showPopup: Bool

    @State private var task        = ""
    @State private var localMode   = 0

    var body: some View {
        ZStack {
            Color.black.opacity(0.75).ignoresSafeArea()

            RoundedRectangle(cornerRadius: 38)
                .fill(Color(red: 0.04, green: 0.04, blue: 0.05))
                .frame(width: 340, height: 430)
                .overlay(
                    RoundedRectangle(cornerRadius: 32)
                        .fill(Color.white.opacity(0.03))
                        .padding(18)
                        .overlay(
                            VStack(alignment: .leading, spacing: 20) {

                                Text("Set your session")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)

                                // Task input
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Put your task here!")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 15))

                                    TextField("your task", text: $task)
                                        .padding()
                                        .background(Color.white.opacity(0.08))
                                        .cornerRadius(16)
                                        .foregroundColor(.white)
                                }

                                VStack(alignment: .leading, spacing: 14) {
                                    Text("Choose your mode!")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 15))

                                    HStack(spacing: 12) {
                                        ModeButton(
                                            assetName: AppEmoji.focus.rawValue,
                                            title: "Focus",
                                            isSelected: localMode == 0
                                        ) { localMode = 0 }

                                        ModeButton(
                                            assetName: AppEmoji.breakTime.rawValue,
                                            title: "Break",
                                            isSelected: localMode == 1
                                        ) { localMode = 1 }

                                        ModeButton(
                                            assetName: AppEmoji.longBreak.rawValue,
                                            title: "Long Break",
                                            isSelected: localMode == 2
                                        ) { localMode = 2 }
                                    }
                                }

                                // Buttons
                                HStack(spacing: 14) {
                                    Button {
                                        // start to TimerView via NotificationCenter
                                        NotificationCenter.default.post(
                                            name: .startSessionFromPopup,
                                            object: nil,
                                            userInfo: ["mode": localMode]
                                        )
                                        showPopup = false
                                    } label: {
                                        HStack(spacing: 8) {
                                            Image(systemName: "play.fill")
                                            Text("Start").fontWeight(.bold)
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 18)
                                        .background(Color(red: 1, green: 0.25, blue: 0.3))
                                        .foregroundColor(.white)
                                        .cornerRadius(24)
                                    }

                                    Button {
                                        showPopup = false
                                    } label: {
                                        Text("Cancel")
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 18)
                                            .background(Color.white.opacity(0.12))
                                            .foregroundColor(.white)
                                            .cornerRadius(24)
                                    }
                                }
                                .padding(.top, 10)
                            }
                            .padding(24)
                        )
                )
        }
    }
}


struct ModeButton: View {
    let assetName: String
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(assetName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)

                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 90)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.black.opacity(0.45))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(
                        isSelected ? Color.orange : Color.clear,
                        lineWidth: 2
                    )
            )
        }
    }
}


struct TimerView: View {
    @State private var selectedMode:  Int  = 0
    @State private var timeRemaining: Int  = 1500
    @State private var isRunning:     Bool = false

    let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    // color ring 
    private var ringColor: Color {
        switch selectedMode {
        case 1:  return .orange
        case 2:  return .purple
        default: return .yellow
        }
    }

    private var totalTime: Double {
        Double(totalSeconds(for: selectedMode))
    }

    private var progress: Double {
        Double(timeRemaining) / totalTime
    }

    var body: some View {
        VStack(spacing: 25) {

            // ── Progress Ring
            ZStack {
                // Track abu
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 15)
                    .frame(width: 230, height: 230)

                // Arc kuning (berkurang seiring waktu)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        ringColor,
                        style: StrokeStyle(lineWidth: 15, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .frame(width: 230, height: 230)
                    .animation(.linear(duration: 0.5), value: progress)

                // Teks di tengah
                VStack(spacing: 10) {
                    Text(formatTime(timeRemaining))
                        .font(.system(size: 42, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)

                    Text(modeTitle)
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                }
            }

            // segmented mode picker
            Picker("", selection: $selectedMode) {
                Text("Focus").tag(0)
                Text("Break").tag(1)
                Text("Long").tag(2)
            }
            .pickerStyle(.segmented)
            .onChange(of: selectedMode) { _ in resetTimer() }

            // play / Pause + Reset
            HStack(spacing: 20) {
                Button {
                    isRunning.toggle()
                } label: {
                    HStack {
                        Image(systemName: isRunning ? "pause.fill" : "play.fill")
                        Text(isRunning ? "Pause" : "Start")
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 14)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(25)
                }

                Button { resetTimer() } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .foregroundColor(.white)
                        .clipShape(Circle())
                }
            }
        }
        //countdown tick
        .onReceive(ticker) { _ in
            guard isRunning else { return }
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                isRunning = false
            }
        }
        // start session
        .onReceive(
            NotificationCenter.default.publisher(for: .startSessionFromPopup)
        ) { notification in
            guard let mode = notification.userInfo?["mode"] as? Int else { return }
            selectedMode  = mode
            timeRemaining = totalSeconds(for: mode)
            isRunning     = true
        }
    }

    //Helpers

    private var modeTitle: String {
        switch selectedMode {
        case 1:  return "Break Time"
        case 2:  return "Long Break"
        default: return "Focus Time"
        }
    }

    private func resetTimer() {
        isRunning     = false
        timeRemaining = totalSeconds(for: selectedMode)
    }

    private func totalSeconds(for mode: Int) -> Int {
        switch mode {
        case 1:  return 300
        case 2:  return 900
        default: return 1500
        }
    }

    private func formatTime(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}

//Notification bridge

extension Notification.Name {
    static let startSessionFromPopup = Notification.Name("startSessionFromPopup")
}

#Preview {
    FirstScreen()
}
