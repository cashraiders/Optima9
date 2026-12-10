import SwiftUI

@main
struct RedlineMercerCabApp: App {
    var body: some Scene {
        WindowGroup {
            MercerControlRoom()
                .environment(\.locale, Locale(identifier: "en_US"))
                .preferredColorScheme(.light)
                .tint(MeterInk.red)
        }
    }
}
