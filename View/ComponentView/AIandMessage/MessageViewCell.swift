//
//  MessageViewCell.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI

struct MessageViewCell: View {
    @State private var phoneNumber: String = ""
    var body: some View {
        HStack{
            TextField("Enter phone number here", text: $phoneNumber)
                .padding(.leading, 36)
                .padding(.vertical, 10)
                .padding()
                .background(.white,in:RoundedRectangle(cornerRadius: 20))
               
                .overlay(
                    HStack {
                        Text("To:")
                            .foregroundStyle(.black.opacity(0.8))
                            .padding(.leading, 10)
                       Spacer()
                    }
                    
                )
            NavigationLink{
                WriteMessageView(to: phoneNumber)
            }label: {
                Text("Write Message")
                    .foregroundStyle(.teal)
            }
        }
    }
}

#Preview {
    MessageViewCell()
}
