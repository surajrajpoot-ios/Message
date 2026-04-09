//
//  ProfileButtonSectionView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI

struct ProfileButtonSectionView: View {
    var body: some View {
        VStack{
            Text("hi,Suraj kumar")
                .foregroundStyle(.white)
            Button {
                
            } label: {
                Text("Manage your Google Account")
                    .padding()
                    .frame(maxWidth: 300)
                    .foregroundStyle(.teal)
            }
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white, lineWidth: 1)
            )
            
            Button {
                
            } label: {
                Text("Switch Account")
                    .padding()
                    .padding(.trailing,170)
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .background(.black)
                    .cornerRadius(20)
            }
            .overlay {
                HStack(){
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.white)
                }
                .padding(.trailing)
            }
        }
    }
}

#Preview {
    ProfileButtonSectionView()
}
