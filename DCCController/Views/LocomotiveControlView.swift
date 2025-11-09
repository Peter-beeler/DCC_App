import SwiftUI

struct LocomotiveControlView: View {

    let locomotive: Locomotive
    @State private var speed: Double = 0.45
    @State private var showingEmergencyStop = false
    @State private var direction = 0 // 0 for Forward, 1 for Reverse

    var body: some View {
        ZStack {
            Color(hex: "#101922").edgesIgnoringSafeArea(.all)

            ScrollView {
                VStack(spacing: 16) {
                    // Top Bar
                    HStack {
                        Image(systemName: "arrow.backward.circle")
                            .font(.title)
                        Spacer()
                        VStack {
                            Text(locomotive.name)
                                .font(.spaceGrotesk(size: 20, weight: .bold))
                            Text("Addr: \\(locomotive.address) | Speed Steps: \\(locomotive.maxSpeed)")
                                .font(.spaceGrotesk(size: 14))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "person.circle")
                            .font(.title)
                    }
                    .padding()

                    // Speed Display
                    Text("\\(Int(speed * Double(locomotive.maxSpeed)))")
                        .font(.system(size: 96, weight: .bold))
                    Text("Scale MPH")
                        .font(.spaceGrotesk(size: 18))
                        .foregroundColor(.gray)

                    // Speed Slider
                    SpeedSlider(value: $speed)
                        .padding(.horizontal)

                    // Direction & E-Stop
                    HStack {
                        Picker("Direction", selection: $direction) {
                            Text("Forward").tag(0)
                            Text("Reverse").tag(1)
                        }
                        .pickerStyle(SegmentedPickerStyle())

                        Button(action: { showingEmergencyStop = true }) {
                            VStack {
                                Image(systemName: "hand.raised.fill")
                                Text("STOP")
                            }
                            .padding()
                            .background(Color.red)
                            .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)

                    // Function Grid
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 16) {
                        ForEach(0..<8) { index in
                            Button(action: {}) {
                                VStack {
                                    Text("F\\(index)")
                                        .font(.caption)
                                    Image(systemName: "lightbulb")
                                        .font(.title)
                                    Text("Function")
                                        .font(.caption)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                }
            }
        }
        .foregroundColor(.white)
        .navigationBarHidden(true)
        .sheet(isPresented: $showingEmergencyStop) {
            EmergencyStopView()
        }
    }
}

struct SpeedSlider: View {
    @Binding var value: Double

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 10)
                Rectangle()
                    .fill(Color(hex: "#137fec"))
                    .frame(width: geometry.size.width * CGFloat(self.value), height: 10)
                Circle()
                    .fill(Color(hex: "#137fec"))
                    .frame(width: 30, height: 30)
                    .offset(x: geometry.size.width * CGFloat(self.value) - 15)
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { gesture in
                                self.value = Double(gesture.location.x / geometry.size.width)
                                    .clamped(to: 0...1)
                            }
                    )
            }
            .cornerRadius(5)
        }
        .frame(height: 30)
    }
}

extension Comparable {
    func clamped(to limits: ClosedRange<Self>) -> Self {
        return min(max(self, limits.lowerBound), limits.upperBound)
    }
}

struct LocomotiveControlView_Previews: PreviewProvider {
    static var previews: some View {
        LocomotiveControlView(locomotive: Locomotive(name: "Big Boy 4014", address: 4014, imageUrl: "", speed: 28, maxSpeed: 128, lastUsed: "2 days ago", isFavorite: true))
            .preferredColorScheme(.dark)
    }
}
