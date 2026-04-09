//
//  WriteMessageView.swift
//  Google Message
//
//  Created by surajkumar on 05/04/26.
//

import SwiftUI

struct WriteMessageView: View {
   @State var to: String
    @State private var message: String = ""
   @ObservedObject var messagesList = Messages()
    var body: some View {
        ZStack{
            Color("HeadColor")
                .ignoresSafeArea()
            VStack {
                ZStack(alignment: .topLeading) {
                    
                    TextEditor(text: $message)
                        .font(Font.system(size: 20, weight: .regular, design: .default))
                        .frame(width: 400, height: 220)
                        .background(Color(.systemBackground))
                        .cornerRadius(20)
                        .overlay(
                            ZStack(alignment: .topLeading) {
                                if message.isEmpty {
                                    Text("write message here")
                                        .foregroundColor(.gray)
                                        .padding(.bottom, 190)
                                        .padding(.trailing, 200)
                                }
                            }
                        )
                
                }
                Button {
                    messagesList.insertMessage(messagerName: to, message: message, numberOfTimes: 3)
                } label: {
                    Text("Send")
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .cornerRadius(20)
                }

            }
            
           
        }
     
        .navigationTitle("Write Message")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color("HeadColor"), for:.navigationBar )
        .toolbarBackground(.visible, for:.navigationBar )
        .toolbarColorScheme(.dark, for:.navigationBar )
        
    }
}

#Preview {
    WriteMessageView(to: "")
}
