//
//  ChatView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI

struct ChatView: View {
    
    let userName: String
    @State private var chatMessages: [String] = []
    @State private var inputText = ""
    
    let aiService = AIService()
    
    var body: some View {
        VStack {
            
            ScrollView {
                ForEach(chatMessages, id: \.self) { msg in
                    HStack {
                        if msg.starts(with: "You") { Spacer() }
                        Text(msg)
                            .padding()
                            .background(msg.starts(with: "You") ? Color.blue : Color.gray.opacity(0.3))
                            .foregroundColor(msg.starts(with: "You") ? .white : .black)
                            .cornerRadius(12)
                        
                        if msg.starts(with: "AI") { Spacer() }
                    }
                    .padding(.horizontal)
                }
                
            }
            .padding(.top,200)
            
            HStack() {
                TextField("Message...", text: $inputText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                    .background(.black.opacity(0.01))
                    .cornerRadius(20)
                Button("Send") {
                    sendMessage()
                }
            }
            .padding()
            .padding(.bottom,20)
        }
        .ignoresSafeArea(edges: .all)
        .background(Color("HeadColor"))
        .navigationTitle(userName)
        .toolbarBackground(Color("HeadColor"), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
       .toolbarColorScheme(.dark, for: .navigationBar)
    }
    
    func sendMessage() {
        let userMsg = "You: \(inputText)"
        chatMessages.append(userMsg)
        let prompt = inputText
        inputText = ""
        aiService.sendMessage(prompt: prompt) { response in
            DispatchQueue.main.async {
                chatMessages.append("AI: \(response)")
            }
        }
    }
    
}

