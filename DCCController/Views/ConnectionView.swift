import SwiftUI

struct ConnectionView: View {

    let discoveredStations: [CommandStation] = [
        CommandStation(name: "DCC-EX Mainline", address: "192.168.1.101"),
        CommandStation(name: "Yard Controller", address: "192.168.1.102")
    ]

    @State private var manualIPAddress: String = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "#1C1C1E").edgesIgnoringSafeArea(.all)

                VStack {
                    // Header
                    HStack {
                        Spacer()
                        Text("Connect to a Station")
                            .font(.spaceGrotesk(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "arrow.clockwise")
                                .foregroundColor(Color(hex: "#007AFF"))
                        }
                    }
                    .padding()

                    // List of Discovered Stations
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(discoveredStations) { station in
                                StationRow(station: station)
                            }
                        }
                        .padding()
                    }

                    // Manual Connection Section
                    VStack {
                        Text("Or Connect Manually")
                            .font(.headline)
                            .foregroundColor(.gray)
                            .padding(.top)

                        TextField("Enter IP Address", text: $manualIPAddress)
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(10)
                            .padding()

                        Button("Connect") {
                            // Action for manual connection
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(hex: "#007AFF"))
                        .cornerRadius(20)
                        .padding()
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct CommandStation: Identifiable {
    let id = UUID()
    let name: String
    let address: String
}

struct StationRow: View {
    let station: CommandStation

    var body: some View {
        HStack {
            Image(systemName: "train.side.middle.car")
                .font(.largeTitle)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)

            VStack(alignment: .leading) {
                Text(station.name)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(station.address)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Button("Connect") {
                // Action for connecting to a discovered station
            }
            .foregroundColor(.white)
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color(hex: "#34C759"))
            .cornerRadius(20)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}

struct ConnectionView_Previews: PreviewProvider {
    static var previews: some View {
        ConnectionView()
            .preferredColorScheme(.dark)
    }
}
