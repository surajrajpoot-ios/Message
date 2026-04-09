//
//  ContentView.swift
//  Google Message
//
//  Created by surajkumar on 03/04/26.
//

import SwiftUI
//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
struct ContentView: View {
     @StateObject var messages = Messages()
    var body: some View {
       NavigationStack{
            ZStack() {
                VStack(spacing:0) {
                    HeadView()
                    ScrollView{
                        LazyVStack {
                            ForEach(messages.messages.indices, id: \.self) { index in
                                NavigationLink{
                                    ShowMessageView(text: messages.messages[index].Message)
                                    
                                } label: {
                                    NotificationView(MessagerName: messages.messages[index].MessagerName, Message: messages.messages[index].Message,numberOfTime: messages.messages[index].NumberOfTimes)
                                }
                            }
                            
                        }
                        .padding(.top,25)
                        .background(.black)
                        .cornerRadius(40)
                        .ignoresSafeArea(edges: .bottom)
                    }
                    
                }
                .padding(.top,5)
                .background(Color("HeadColor"))
                AIandMessage()
            }
            
        }
    
        
    }
}
#Preview {
    ContentView()
}

