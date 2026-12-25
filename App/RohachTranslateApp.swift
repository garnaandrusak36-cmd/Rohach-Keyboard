
import SwiftUI

@main
struct RohachTranslateApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            Color(red: 0.07, green: 0.08, blue: 0.11)
                .ignoresSafeArea()

            VStack(spacing: 25) {
                Text("ROHACH")
                    .font(.system(size: 32, weight: .black))
                    .foregroundColor(.white)

                Text("TRANSLATE KEYBOARD")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.green)

                Image(systemName: "keyboard")
                    .font(.system(size: 65))
                    .foregroundColor(
                        Color(red: 0.64, green: 0.90, blue: 0.20)
                    )

                Text("Your keyboard. Your language.")
                    .foregroundColor(.white)
                    .font(.headline)

                Text("Ukrainian ↔ English")
                    .foregroundColor(.gray)

                Text("ROHACH KEYBOARD")
                    .font(.headline)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        Color(red: 0.64, green: 0.90, blue: 0.20)
                    )
                    .cornerRadius(14)
            }
            .padding(25)
        }
        .preferredColorScheme(.dark)
    }
}
