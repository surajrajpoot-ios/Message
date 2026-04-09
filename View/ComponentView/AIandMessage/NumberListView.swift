//
//  NumberListView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI

struct NumberListView: View {
    var body: some View {
        HStack(alignment: .top,spacing: 20) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
            VStack(alignment: .leading, spacing: 4) {
                Text("Akash")
                    .font(.title2)
                    .fontWeight(.semibold)
                     Text("9575730982")

            }
            Spacer()
        }
        .padding(.leading,20)
        .background(.pink,in:RoundedRectangle(cornerRadius: 30))
        
    }
}

#Preview {
    NumberListView()
}
