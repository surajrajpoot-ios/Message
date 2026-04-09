//
//  MessageView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI

struct MessageView: View {
    
    var body: some View {
        VStack(){
         MessageViewCell()
            ScrollView{
                LazyVStack(spacing:5){
                    ForEach(0..<30){_ in
                        NumberListView()
                    }
                }
            }
        }
        .navigationTitle("New chat").frame(alignment: .leading)
        .toolbarBackground(Color("HeadColor"), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
       .toolbarColorScheme(.dark, for: .navigationBar)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("HeadColor"))
            }
}

#Preview {
    MessageView()
}
