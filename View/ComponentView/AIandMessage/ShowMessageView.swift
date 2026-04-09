//
//  ShowMessageView.swift
//  Google Message
//
//  Created by surajkumar on 05/04/26.
//

import SwiftUI

struct ShowMessageView: View {
    var text:String
    var body: some View {
        Text(text)
            .navigationBarTitle("Show Message")
    }

}

#Preview {
    ShowMessageView(text:"hello")
}
