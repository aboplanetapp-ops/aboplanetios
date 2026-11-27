import SwiftUI

struct ContentView: View {
    @State private var showWelcome = false
    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.97, blue: 0.99).ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("ABO PLANET").font(.system(size: 14, weight: .bold, design: .rounded)).tracking(1.6).foregroundStyle(Color(red: 0.36, green: 0.36, blue: 0.89))
                    Text("Your world,\nin one place.").font(.system(size: 38, weight: .bold, design: .rounded)).foregroundStyle(Color(red: 0.10, green: 0.10, blue: 0.18)).padding(.top, 24)
                    Text("A calm, focused space to discover what matters and keep your everyday orbit moving.").font(.system(size: 18, design: .rounded)).foregroundStyle(.secondary).lineSpacing(5).padding(.top, 14)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("A better starting point").font(.system(size: 21, weight: .bold, design: .rounded))
                        Text("Set an intention, explore a new idea, or simply take a breath. Abo Planet gives you a small, useful moment every day.").font(.system(size: 16, design: .rounded)).foregroundStyle(.secondary).lineSpacing(4)
                    }.padding(22).background(.white, in: RoundedRectangle(cornerRadius: 22)).shadow(color: .black.opacity(0.06), radius: 18, y: 8).padding(.top, 30)
                    Button { showWelcome = true } label: { Text("Begin your journey  →").font(.system(size: 16, weight: .semibold, design: .rounded)).frame(maxWidth: .infinity).frame(height: 54).foregroundStyle(.white).background(Color(red: 0.36, green: 0.36, blue: 0.89), in: RoundedRectangle(cornerRadius: 16)) }.padding(.top, 22)
                    Text("Available on iPhone").font(.system(size: 13, design: .rounded)).foregroundStyle(.secondary).frame(maxWidth: .infinity).padding(.top, 22)
                    Image("apple").resizable().scaledToFit().frame(width: 205).frame(maxWidth: .infinity).padding(.top, 8)
                }.padding(.horizontal, 24).padding(.top, 26).padding(.bottom, 26)
            }
        }.alert("Welcome to Abo Planet", isPresented: $showWelcome) { Button("Continue", role: .cancel) {} } message: { Text("Your daily orbit starts here.") }
    }
}
#Preview { ContentView() }
