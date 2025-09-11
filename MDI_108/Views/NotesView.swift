//
//  NotesView.swift
//  MDI_108
//
//  Created by Robert Nikolas Torres on 9/6/25.
//

import SwiftUI

struct NotesView: View {
    var body: some View {
        NavigationStack{
            ZStack{
                LinearGradient(
                    gradient: Gradient(colors: [.white, .gray]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea(edges: .all)
                
                ScrollView{
                    Text("Note")
                    Text("Note")
                    Text("Note")
                    Text("Note")
                    Text("Note")
                    Text("Note")
                    Text("Note")

                }
            }
        }
    }
}

#Preview {
    NotesView()
}
