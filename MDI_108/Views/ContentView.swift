//
//  ContentView.swift
//  MDI_108
//
//  Created by Robert Nikolas Torres on 9/6/25.
//

import SwiftUI
//import CoreData
//import Foundation

struct ContentView: View {
    let fontSize: Double
    //    @AppStorage(SETTINGS_THEME_KEY) private var theme: Theme = .system
    //    @AppStorage(SETTINGS_APP_ACCENT_COLOR_KEY) private var appAccentColor: Color = .accentColor
    
    
    //    var colorScheme: ColorScheme? {
    //        switch(theme) {
    //        case .light:
    //            return .light
    //        case .dark:
    //            return .dark
    //        case .system:
    //            return nil
    //        }
    //    }
    
    var body: some View {
        TabView {
            HomeView(fontSize: fontSize)
                .tabItem{ Label("Notes", systemImage: "note.text")}
            
            SettingsView()
                .tabItem{ Label("Settings", systemImage: "gearshape.fill")}
        }
        //        .tint(appAccentColor)
        //        .preferredColorScheme(colorScheme)
    }
}
struct HomeView: View {
    let fontSize: Double
    
    var body: some View {
        NavigationView {
            VStack (spacing: 16) {
                Text("Welcome to My Settings App")
                    .font(.system(size: fontSize + 2, weight: .semibold))
                    .multilineTextAlignment(.center)
                
                Text("Your theme, font size and accent color are remembered across launches.")
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                Button("Try a Tinted Button") { print("Tapped!") }
                
                if let url = URL(string:"https://apple.com") {
                    Link("Open Apple", destination: url)
                }
            }
            .padding()
            .navigationBarTitle("Home")
        }
    }
}

#Preview {
    RootView()
}
//            ZStack {
//                LinearGradient(
//                    gradient: Gradient(colors: [.white, .gray]),
//                    startPoint: .topLeading,
//                    endPoint: .bottomTrailing
//                )
//                .ignoresSafeArea(edges: .all)
//                
//                VStack {
//                    Image(systemName: "note.text")
//                        .imageScale(.large)
//                        .foregroundStyle(.tint)
//                    Text("Notes")
//                    TextField("Enter new note...", text: .constant(""))
//                        
//                        .padding()
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 8)
//                                .stroke(Color.gray, lineWidth: 1)
//                        )
//                }

