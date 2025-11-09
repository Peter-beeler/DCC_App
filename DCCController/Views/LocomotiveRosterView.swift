import SwiftUI

struct LocomotiveRosterView: View {

    // Mock data for the roster
    @State var locomotives: [Locomotive] = [
        Locomotive(name: "Big Boy 4014", address: 4014, imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuA4BTZb2ib6fCz91B8QKgzaUI-cwnpxhABH6StaHsbmU728I1vXIs6tBKEwXbpePB0YGDsurMifdy-IfOxirTebBcFhVyld7rVNfmtJVmCEb2eqbk39Kim-eVkIm32wqqQ8xMtxDP15zCisNioqGG9ZKxBshL19ZWkqUfek2KcfSWLG1KzmP4mjwYf5NwxJXb9kqreBb6SOB85HYAXdosmMOVmC7373GAYAVyyUMdP8FP4lSwe2bmzvG6wGdVUR-uYfsmIUoqE3KO_n", speed: 28, maxSpeed: 128, lastUsed: "2 days ago", isFavorite: true),
        Locomotive(name: "Santa Fe F7", address: 345, imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDEF8WUkfagfgnwO_PWIiQrMoDwn_nRV4T1FkoWBINCLwEyqFbv-Lh7TMqUTBSiHCcFqqFAh-ZU_R-8kDXc6KbmLDlKyp_xh8B0U3Kx70nAj4-JdSOhOr41wfoLmNVNC272nS4kldx9x6_r-ycqx446N-7GUU8AUrAcxYVJ8r28ZYZAU9ckPsa31Bjzqdu4l40D38cN9AkL3i8xCqZ2K0f7eGcEXJtc0M1Bx7zdWUZ5eq3OIcdyToSsQOKiqkQToxeq-Qqgyu-Erfry", speed: 0, maxSpeed: 128, lastUsed: "5 days ago", isFavorite: false),
        Locomotive(name: "GP40-2", address: 3015, imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuA_2-MzDZYoXxvOAsdYw1dnWB_pmY9tK5XtUY1qJ8UAeQyjp1EcEL1J0eRAgQI_4b6lFPUrgJaLamnHJeq8xmJ6F-8AYTPxQvKGFryvWH9TaoBEt9fiRyKh7IcXwG3SJfZlXMJX-ExqOYVNJT67DrqvVrAvcw9rsMkzqsCj8YENpuP-reHVOOuZKvuC5zZPTibqc1i9wFkF2mjbPxY2ZnGfU55F9LMc1_nCnM5tuir0kEvK5GVa2TszZs4BFpVGqp3nv3AkRwg4t3fm", speed: 15, maxSpeed: 128, lastUsed: "1 week ago", isFavorite: false)
    ]

    @State private var searchText = ""

    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                Color(hex: "#2c3e50").edgesIgnoringSafeArea(.all)

                VStack {
                    // Header
                    HStack {
                        Text("Locomotives")
                            .font(.spaceGrotesk(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding()

                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search by name or address...", text: $searchText)
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Locomotive List
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(locomotives) { locomotive in
                                NavigationLink(destination: LocomotiveControlView(locomotive: locomotive)) {
                                    LocomotiveRow(locomotive: locomotive)
                                }
                            }
                        }
                        .padding()
                    }
                }

                RosterToolbar()
            }
            .navigationBarHidden(true)
        }
    }
}

struct LocomotiveRow: View {
    let locomotive: Locomotive

    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: locomotive.imageUrl)) { image in
                image.resizable()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 64, height: 64)
            .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(locomotive.name)
                    .font(.spaceGrotesk(size: 18, weight: .medium))
                    .foregroundColor(.white)
                Text("Speed: \\(locomotive.speed)/\\(locomotive.maxSpeed) • Used: \\(locomotive.lastUsed)")
                    .font(.spaceGrotesk(size: 14))
                    .foregroundColor(.gray)
                Text("DCC: \\(locomotive.address)")
                    .font(.spaceGrotesk(size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: locomotive.isFavorite ? "star.fill" : "star")
                .foregroundColor(locomotive.isFavorite ? Color(hex: "#f1c40f") : .gray)
                .font(.system(size: 24))
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}

struct RosterToolbar: View {
    var body: some View {
        HStack {
            Button(action: {}) {
                VStack {
                    Image(systemName: "arrow.up.arrow.down")
                    Text("Sort")
                }
                .foregroundColor(.white)
            }

            Spacer()

            Button(action: {}) {
                Image(systemName: "plus")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .padding(16)
                    .background(Color(hex: "#2ecc71"))
                    .clipShape(Circle())
                    .shadow(radius: 10)
            }

            Spacer()

            Button(action: {}) {
                VStack {
                    Image(systemName: "square.and.arrow.up")
                    Text("Export")
                }
                .foregroundColor(.white)
            }
        }
        .padding()
        .background(Color(hex: "#2c3e50").opacity(0.8))
    }
}

struct LocomotiveRosterView_Previews: PreviewProvider {
    static var previews: some View {
        LocomotiveRosterView()
            .preferredColorScheme(.dark)
    }
}
