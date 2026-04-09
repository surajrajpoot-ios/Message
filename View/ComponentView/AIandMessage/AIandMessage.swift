//
//  AIandMessage.swift
//  Google Message
//
//  Created by surajkumar on 03/04/26.
//

import SwiftUI

struct AIandMessage: View {
   @ObservedObject var message=Messages()
    var body: some View {
        HStack{
            Spacer()
            VStack(spacing:50){
                Spacer()
                NavigationLink{
                    ChatView(userName: "AI Assistant")
                } label: {
                    
                    
                    Image( "Gemini")
                        .resizable()
                        .clipShape(.circle)
                        .frame(width: 70, height: 70)
                }
                NavigationLink{
                   MessageView()
                } label: {
                    
                    Image(systemName: "message")
                        .resizable()
                        .foregroundStyle(.white)
                        .frame(width: 50, height: 50)
                        .padding()
                        .background(Color("Message"),in:Circle())
                       
                    
                }
        }
       
    }
        .padding()
    }
}

#Preview {
    AIandMessage()
}
