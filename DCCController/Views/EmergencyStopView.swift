import SwiftUI

struct EmergencyStopView: View {
    @State private var stopScope = 0 // 0 for Selected Loco, 1 for All Locos
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        ZStack {
            Color(hex: "#221010").edgesIgnoringSafeArea(.all)

            VStack(spacing: 24) {
                Text("EMERGENCY STOP")
                    .font(.spaceGrotesk(size: 32, weight: .bold))
                    .foregroundColor(.white)

                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    VStack {
                        Image(systemName: "hand.raised.fill")
                            .font(.system(size: 80))
                        Text("TAP TO STOP")
                            .font(.spaceGrotesk(size: 16, weight: .bold))
                    }
                    .padding(40)
                    .foregroundColor(.white)
                    .background(Color(hex: "#ec1313"))
                    .clipShape(Circle())
                    .shadow(color: Color(hex: "#ec1313").opacity(0.5), radius: 20, x: 0, y: 10)
                }

                Text("Apply to:")
                    .foregroundColor(.white.opacity(0.8))

                Picker("Apply to:", selection: $stopScope) {
                    Text("Selected Loco Only").tag(0)
                    Text("All Locos").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                Button("Cancel") {
                    presentationMode.wrappedValue.dismiss()
                }
                .foregroundColor(.white.opacity(0.8))
            }
            .padding()
        }
    }
}

struct EmergencyStopView_Previews: PreviewProvider {
    static var previews: some View {
        EmergencyStopView()
            .preferredColorScheme(.dark)
    }
}
