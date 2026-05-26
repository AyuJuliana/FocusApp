import SwiftUI

enum SessionMode: String, CaseIterable, Codable {
    case focus = "Focus"
    case breakMode = "Break"
    case longBreak = "Long Break"

    var defaultSeconds: Int {
        switch self {
        case .focus: return 25 * 60
        case .breakMode: return 5 * 60
        case .longBreak: return 15 * 60
        }
    }

    var ringColor: Color {
        switch self {
        case .focus: return .yellow
        case .breakMode: return .orange
        case .longBreak: return Color(red: 0.6, green: 0.4, blue: 1.0)
        }
    }
}

struct SecondScreen: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    StatsHeaderRow()
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        .padding(.bottom, 20)

                    // Title
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Your Stats")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        Text("Thursday, 12 March 2026")
                            .font(.system(size: 13))
                            .foregroundColor(Color(white: 0.4))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)

                    StatsStreakCard()
                        .padding(.horizontal, 20)

                    StatsTimeSession()
                        .padding(.horizontal, 0)

                    StatsEmptyView()
                        .padding(16)

                }

            }
        }
    }
}
struct StatsHeaderRow: View {
    var body: some View {
        HStack {
            Spacer()
            HStack(spacing: 8) {
                Text("Focus App")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                Image(AppEmoji.focus.rawValue)
                    .resizable()
                    .frame(width: 24, height: 24)
            }
            Spacer()
            Color.clear.frame(width: 34, height: 34)
        }
    }
}

struct StatsStreakCard: View {

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                    Text("0 Day")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                Text("day streak")
                    .font(.system(size: 14))
                    .foregroundColor(Color(white: 0.5))
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(Color(red: 1.0, green: 0.5, blue: 0.1).opacity(0.15))
                    .frame(width: 70, height: 70)
                Image(AppEmoji.fire.rawValue)
                    .resizable()
                    .frame(width: 24, height: 24)

            }
        }
        .padding(20)
        .background(Color(white: 0.1))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

struct StatsTimeSession: View {
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    let stats = [
        ("0 min", "Focus", Color.red),
        ("0 min", "Break", Color.green),
        ("0 min", "Long Break", Color.blue)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                
                ForEach(stats, id: \.1) { stat in
                    
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.gray.opacity(0.2)) // warna kotak sama
                        .frame(height: 120)
                        .overlay(
                            VStack(alignment: .center, spacing: 7){
                                
                                Text(stat.0)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white) // angka tetap putih
                                
                                Text(stat.1)
                                    .font(.system(size:12, weight: .thin))
                                    .foregroundColor(stat.2) // hanya label yang berwarna
                                
                            }
                            .padding()
                        )
                }
            }
            .padding()
        }
    }
}

struct StatsEmptyView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(AppEmoji.noted.rawValue)
                .resizable()
                .frame(width: 52, height: 52)
                .opacity(0.4)
            Text("No sessions yet")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(Color(white: 0.5))
            Text("Start a focus session to see your stats here")
                .font(.system(size: 14))
                .foregroundColor(Color(white: 0.3))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

#Preview {
    SecondScreen()
}
