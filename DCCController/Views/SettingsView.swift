import SwiftUI

struct SettingsView: View {
    @State private var isHapticFeedbackOn = true
    @State private var isColorblindModeOn = false
    @State private var isAnalyticsOn = true

    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "#101922").edgesIgnoringSafeArea(.all)
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        // Connection Status Section
                        Section(header: Text("Connection Status").foregroundColor(.gray).padding(.horizontal)) {
                            CardView {
                                ConnectionStatusCard()
                            }
                        }

                        // Saved Command Stations Section
                        Section(header: Text("Saved Command Stations").foregroundColor(.gray).padding(.horizontal)) {
                            CardView {
                                VStack {
                                    NavigationLink(destination: Text("Home Layout Details")) {
                                        SettingsRow(title: "Home Layout", value: "192.168.1.100")
                                    }
                                    Divider().background(Color.gray)
                                    NavigationLink(destination: Text("Club Layout Details")) {
                                        SettingsRow(title: "Club Layout", value: "10.0.0.52")
                                    }
                                }
                            }
                        }

                        // General Settings Section
                        Section(header: Text("General").foregroundColor(.gray).padding(.horizontal)) {
                            CardView {
                                VStack {
                                    NavigationLink(destination: Text("Default Speed Steps")) {
                                        SettingsRow(title: "Default Speed Steps", value: "128")
                                    }
                                    Divider().background(Color.gray)
                                    Toggle("Haptic Feedback", isOn: $isHapticFeedbackOn)
                                        .padding()
                                }
                            }
                        }

                    }
                }
                .navigationTitle("Settings")
            }
        }
    }
}

struct CardView<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding()
            .background(Color(hex: "#1c2127"))
            .cornerRadius(12)
            .padding(.horizontal)
    }
}

struct SettingsRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.white)
            Spacer()
            Text(value)
                .foregroundColor(.gray)
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
    }
}

struct ConnectionStatusCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle()
                    .fill(Color.green)
                    .frame(width: 12, height: 12)
                Text("Connected")
                    .font(.headline)
                    .foregroundColor(.white)
            }

            VStack(spacing: 8) {
                HStack { Text("Type").foregroundColor(.gray); Spacer(); Text("Wi-Fi").foregroundColor(.white) }
                HStack { Text("Address").foregroundColor(.gray); Spacer(); Text("192.168.1.100").foregroundColor(.white) }
                HStack { Text("Latency").foregroundColor(.gray); Spacer(); Text("25ms").foregroundColor(.white) }
            }

            HStack {
                Button(action: {}) {
                    Text("Disconnect")
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.red.opacity(0.2))
                        .foregroundColor(.red)
                        .cornerRadius(8)
                }
                Button(action: {}) {
                    Text("Reconnect")
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(8)
                }
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .padding(.vertical)
    }
}


struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .preferredColorScheme(.dark)
    }
}
