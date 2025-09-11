//
//  HomeView.swift
//  MDI_108
//
//  Created by Robert Nikolas Torres on 9/6/25.
//

import SwiftUI
//
//struct HomeView: View {
//    
//    @AppStorage(SETTINGS_THEME_KEY) private var theme: Theme = .system
//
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
//    
//    var body: some View {
//
//        NavigationStack {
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
//                        .padding()
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 8)
//                                .stroke(Color.gray, lineWidth: 1)
//                        )
//                }
//                .padding()
//            }
//        }
//    }
//}
//
//#Preview {
//    HomeView()
//}
