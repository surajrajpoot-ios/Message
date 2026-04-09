//
//  NotificationView.swift
//  Google Message
//
//  Created by surajkumar on 03/04/26.
//

import SwiftUI

struct NotificationView: View {
    var MessagerName:String
    var Message:String
    var numberOfTime:Int
    var body: some View {
        HStack(alignment: .top,spacing: 20) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
            VStack(alignment: .leading, spacing: 4) {
                Text("\(MessagerName)")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("\(Message)")
                    .frame(maxWidth: 230, alignment: .leading)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            VStack{
                Text("12:34")
                    .font(.caption)
                    .fontWeight(.semibold)
               Text("\(numberOfTime)")
                    .frame(width: 30, height: 30)
                    .background(.teal)
                    .clipShape(Circle())
            }
                
        }
        .padding(.horizontal)
        .foregroundStyle(.white)
    }
}

#Preview {
    NotificationView( MessagerName:"suraj kumar" ,Message:"hello baby",numberOfTime:1)
}
