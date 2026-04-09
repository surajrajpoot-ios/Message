//
//  HeadView.swift
//  Google Message
//
//  Created by surajkumar on 03/04/26.
//

import SwiftUI

struct HeadView: View {
    var body: some View {
       
        HStack(alignment:.top, spacing:20){
                Text("Google Messages")
                    .font(.title)
                    .fontWeight(.medium)
                Spacer()
            HStack(spacing:25){
                NavigationLink{
                    
                }label:{
                    Image(systemName: "magnifyingglass")
                        .resizable()
                        .frame(width: 30, height: 32)
                }
                
                NavigationLink{
                    ProfileView()
                }label:{
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 40, height: 52)
                }
                
            }
        }
        .ignoresSafeArea()
        .foregroundStyle(.white)
        .padding(.horizontal)
        .background(Color("HeadColor"))
    }
}

#Preview {
    HeadView()
}
