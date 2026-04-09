//
//  DifficultButtonView.swift
//  Google Message
//
//  Created by surajkumar on 05/04/26.
//

import SwiftUI

struct DifficultButtonView: View {
    let items: [Item] = [
        Item(title: "Your profile", icon: "person"),
        Item(title: "Archived", icon: "archivebox"),
        Item(title: "Spam and blocked", icon: "shield"),
        Item(title: "Mark all as read", icon: "checkmark.circle"),
        Item(title: "Device pairing", icon: "desktopcomputer"),
        Item(title: "Your data in Messages", icon: "lock.shield"),
        Item(title: "Message settings", icon: "gearshape"),
        Item(title: "Device pairing", icon: "questionmark.circle")
    ]
    
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            VStack(spacing: 0) {
                ForEach(items.indices, id: \.self) { index in
                    RowView(image: items[index].icon, title: items[index].title)
                    
                    if index != items.count - 1 {
                        Divider()
                            .background(Color.gray.opacity(0.3))
                            .padding(.leading, 50)
                    }
                   
                }
                
            }
            .background(Color(white: 0.1))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding()
        }
    }
}
#Preview {
    DifficultButtonView()
}
struct RowView: View {
    let image:String
    let title:String
    
    var body: some View {
        HStack(spacing: 16) {
            
            Image(systemName: image)
                .foregroundColor(.white)
                .frame(width: 24)
            
            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 16, weight: .medium))
            
            Spacer()
        }
        .padding()
    }
}


