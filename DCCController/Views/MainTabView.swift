import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            LocomotiveRosterView()
                .tabItem {
                    Label("Dashboard", systemImage: "train.side.front.car")
                }

            YardControlView()
                .tabItem {
                    Label("Accessories", systemImage: "switch.2")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
            .preferredColorScheme(.dark)
    }
}
