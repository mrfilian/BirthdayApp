//
//  ContentView.swift
//  BirthdayApp
//
//  Created by Scholar on 8/8/25.
//

import SwiftUI

struct ContentView: View {
    //var body: some View {
        
        @State private var friends: [Friend] = [
            Friend (name: "Juliana", birthday: .now),
            Friend (name: "Jonathan", birthday: Date(timeIntervalSince1970: 0))
          ]
        var body: some View {
            NavigationStack {
                
                List(friends, id:\.name) { friend in
                    HStack {
                        Text(friend.name)
                        Spacer()
                        Text(friend.birthday, format: .dateTime.month(.wide).day().year())
                    }
                }
                .navigationTitle("Birthdays")
            }
        }
    //}
}

#Preview {
    ContentView()
}
