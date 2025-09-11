//
//  SettingsView.swift
//  MDI_108
//
//  Created by Robert Nikolas Torres on 9/7/25.
//

import SwiftUI

struct SettingsView: View {
//    @AppStorage(SETTINGS_THEME_KEY) private var theme: Theme = .system
//    @AppStorage(SETTINGS_APP_ACCENT_COLOR_KEY) private var appAccentColor: Color = .accentColor

    @AppStorage("theme") private var theme: String = "system"
    @AppStorage("fontSize") private var fontSize: Double = 18
    @AppStorage("accentHue") private var accentHue: Double = 0.62

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Theme")) {
                    Picker("Appearance", selection: $theme) {
                        Text("System").tag ("system")
                        Text("Light").tag ("light")
                        Text("Dark").tag ("dark")
                    }
                    .pickerStyle(.segmented)
                }
//                    ColorPicker("Accent Color", selection: $appAccentColor)
                Section(header: Text("Font Size \(Int(fontSize)) pt")) {
                    Slider(value: $fontSize, in: 12...28, step: 1)
                }
                Section(header: Text("Accent Color")) {
                    HStack {
                        Text("Hue")
                        Slider(value: $accentHue, in: 0...1)
                    }
                    HStack {
                        Spacer()
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(hue: accentHue, saturation: 0.75, brightness: 0.95))
                            .frame(width: 120, height: 24)
                        Spacer()
                    }
                }
                Section {
                    Button("Reset to Defaults", role: .destructive) {
                        theme = "system"
                        fontSize = 18
                        accentHue = 0.62
                    }
                }
            }
            .navigationTitle(Text("Settings"))
        }
    }
}


#Preview {
    SettingsView()
}
