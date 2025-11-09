import SwiftUI

struct YardControlView: View {
    @State private var selectedView = 0 // 0 for Map, 1 for List

    var body: some View {
        ZStack {
            Color(hex: "#101922").edgesIgnoringSafeArea(.all)
            VStack {
                Picker("View", selection: $selectedView) {
                    Text("Map").tag(0)
                    Text("List").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                if selectedView == 0 {
                    MapView()
                } else {
                    // Placeholder for the List view
                    Text("List View of Accessories")
                        .foregroundColor(.white)
                }
            }
        }
        .navigationTitle("Yard Control")
    }
}

struct MapView: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Image("yard-map") // Assuming you have an image named "yard-map" in your assets
                .resizable()
                .aspectRatio(contentMode: .fill)
                .edgesIgnoringSafeArea(.all)
                .overlay(Color.black.opacity(0.3))

            VStack(spacing: 16) {
                // Zoom Buttons
                VStack(spacing: 0) {
                    Button(action: {}) { Image(systemName: "plus") }
                        .padding(12)
                        .background(Color.black.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                    Button(action: {}) { Image(systemName: "minus") }
                        .padding(12)
                        .background(Color.black.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }

                // My Location Button
                Button(action: {}) { Image(systemName: "location.fill") }
                    .padding()
                    .background(Color.black.opacity(0.6))
                    .clipShape(Circle())

                // Routes Button
                Button(action: {}) {
                    HStack {
                        Image(systemName: "play.fill")
                        Text("Routes")
                    }
                }
                .padding()
                .background(Color(hex: "#137fec"))
                .foregroundColor(.white)
                .cornerRadius(20)
                .padding(.bottom)
            }
            .foregroundColor(.white)
            .padding()
        }
    }
}

struct YardControlView_Previews: PreviewProvider {
    static var previews: some View {
        YardControlView()
            .preferredColorScheme(.dark)
    }
}
