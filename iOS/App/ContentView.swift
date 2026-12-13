import SwiftUI

private let ink = Color(red: 0.035, green: 0.045, blue: 0.075)
private let violet = Color(red: 0.48, green: 0.34, blue: 0.98)
private let cyan = Color(red: 0.20, green: 0.82, blue: 0.91)

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var selectedTheme = "Midnight"
    @State private var haptics = true
    @State private var suggestions = true

    var body: some View {
        ZStack {
            ink.ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("KEYNOVA").font(.system(size: 27, weight: .black, design: .rounded)).tracking(1.4)
                        Text("বাংলা ও English, এক কিবোর্ডে").font(.subheadline).foregroundStyle(.white.opacity(0.58))
                    }
                    Spacer()
                    Image(systemName: "sparkles").font(.title2).foregroundStyle(cyan)
                        .frame(width: 48, height: 48).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 16))
                }.padding(.horizontal, 22).padding(.top, 18)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        if selectedTab == 0 { home }
                        else if selectedTab == 1 { themes }
                        else { settings }
                    }.padding(20)
                }
                HStack {
                    tab("house.fill", "Home", 0)
                    tab("paintpalette.fill", "Themes", 1)
                    tab("slider.horizontal.3", "Settings", 2)
                }.padding(.top, 12).padding(.bottom, 8).background(Color.white.opacity(0.045))
            }
        }.foregroundStyle(.white)
    }

    private var home: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Your keyboard,").font(.title2.bold())
                    Text("your language.").font(.title2.bold()).foregroundStyle(cyan)
                }
                Spacer()
                Image(systemName: "keyboard.fill").font(.system(size: 36)).foregroundStyle(violet)
            }.padding(20).background(LinearGradient(colors: [violet.opacity(0.28), cyan.opacity(0.10)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 24))

            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("Keyboard preview", subtitle: "Bangla + English layout")
                KeyboardPreview()
            }
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("Get started", subtitle: "Enable KEYNOVA in iPhone Settings")
                setupStep("1", "Open Settings", "General → Keyboard → Keyboards")
                setupStep("2", "Add KEYNOVA", "Tap Add New Keyboard and choose KEYNOVA")
                setupStep("3", "Start typing", "Switch keyboards with the Globe key")
            }
            HStack(spacing: 12) {
                feature("বাংলা", "Bangla typing", "character.bubble")
                feature("Aa", "English mode", "textformat")
                feature("✦", "Smart themes", "paintbrush.pointed")
            }
        }
    }

    private var themes: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("Theme Studio", subtitle: "Choose a look for your keyboard")
            ForEach([("Midnight", Color(red: 0.10, green: 0.12, blue: 0.19), violet), ("Ocean", Color(red: 0.04, green: 0.20, blue: 0.28), cyan), ("Rose", Color(red: 0.28, green: 0.09, blue: 0.19), Color.pink)], id: \.0) { item in
                Button { selectedTheme = item.0 } label: {
                    HStack {
                        RoundedRectangle(cornerRadius: 13).fill(item.1).frame(width: 74, height: 54)
                            .overlay(Text("অ আ ক").font(.headline).foregroundStyle(.white))
                        VStack(alignment: .leading) {
                            Text(item.0).font(.headline)
                            Text("KEYNOVA preset").font(.caption).foregroundStyle(.white.opacity(0.55))
                        }
                        Spacer()
                        if selectedTheme == item.0 { Image(systemName: "checkmark.circle.fill").foregroundStyle(cyan) }
                    }.padding(13).background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18))
                }.buttonStyle(.plain)
            }
            Text("More customization options will be added in upcoming updates.").font(.footnote).foregroundStyle(.white.opacity(0.5))
        }
    }

    private var settings: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("Settings", subtitle: "Control your typing experience")
            Toggle(isOn: $suggestions) { Label("Word suggestions", systemImage: "text.badge.star") }
            Toggle(isOn: $haptics) { Label("Haptic feedback", systemImage: "hand.tap") }
            Divider().overlay(.white.opacity(0.15))
            Label("Privacy first", systemImage: "lock.shield").font(.headline)
            Text("KEYNOVA's basic keyboard works offline. This initial iOS build does not transmit typed text or request Full Access.").font(.subheadline).foregroundStyle(.white.opacity(0.62))
            Label("Keyboard language", systemImage: "globe")
            Text("বাংলা • English").foregroundStyle(cyan)
            Label("Selected theme", systemImage: "paintpalette")
            Text(selectedTheme).foregroundStyle(.white.opacity(0.65))
        }.padding(18).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 22)).tint(cyan)
    }

    private func tab(_ icon: String, _ title: String, _ index: Int) -> some View {
        Button { selectedTab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 18, weight: .semibold))
                Text(title).font(.caption2.weight(.semibold))
            }.foregroundStyle(selectedTab == index ? cyan : .white.opacity(0.48)).frame(maxWidth: .infinity)
        }.buttonStyle(.plain)
    }

    private func sectionTitle(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.title3.bold())
            Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.5))
        }
    }

    private func setupStep(_ number: String, _ title: String, _ detail: String) -> some View {
        HStack(spacing: 13) {
            Text(number).font(.headline).foregroundStyle(ink).frame(width: 32, height: 32).background(cyan, in: Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.subheadline.bold())
                Text(detail).font(.caption).foregroundStyle(.white.opacity(0.55))
            }
            Spacer()
        }.padding(13).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 15))
    }

    private func feature(_ symbol: String, _ title: String, _ icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon).font(.title2).foregroundStyle(cyan)
            Text(symbol).font(.headline)
            Text(title).font(.caption2).foregroundStyle(.white.opacity(0.58))
        }.frame(maxWidth: .infinity).padding(.vertical, 15).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct KeyboardPreview: View {
    private let rows = ["q w e r t y u i o p", "a s d f g h j k l", "⇧ z x c v b n m ⌫", "🌐 123 , English ↵"]
    var body: some View {
        VStack(spacing: 7) {
            HStack { Text("বাংলা").foregroundStyle(cyan); Spacer(); Text("English").foregroundStyle(.white.opacity(0.55)); Image(systemName: "sparkles").foregroundStyle(violet) }.font(.caption.bold()).padding(.horizontal, 5)
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 5) {
                    ForEach(row.split(separator: " "), id: \.self) { key in
                        Text(String(key)).font(.system(size: 13, weight: .medium)).frame(maxWidth: .infinity).frame(height: 35)
                            .background(.white.opacity(key == "English" ? 0.18 : 0.10), in: RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
        }.padding(12).background(Color(red: 0.09, green: 0.10, blue: 0.15), in: RoundedRectangle(cornerRadius: 18))
    }
}
