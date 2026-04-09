//
//  ProfileView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI
struct ProfileView: View {
    var line: some View {
        HStack{
            Divider()
        }
    }
    var body: some View {
        ZStack(){
            Color("HeadColor")
            VStack(){
                ProfileCellView()
                ProfileButtonSectionView()
                Text("More from this App")
                    .font(Font.system(size: 29, weight: .regular, design: .rounded))
                    .foregroundStyle(.white)
                    .padding()
                    .padding(.trailing,100)
                ScrollView() {
                    DifficultButtonView()
                }
            }
                .padding(.top,120)
                    
                .navigationTitle("User Profile")
                .toolbarBackground(Color("HeadColor"), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
               .toolbarColorScheme(.dark, for: .navigationBar)
            }
            
            .ignoresSafeArea()
        }
}
#Preview {
    ProfileView()
}



