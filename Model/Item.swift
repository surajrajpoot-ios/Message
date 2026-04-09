//
//  Item.swift
//  Google Message
//
//  Created by surajkumar on 05/04/26.
//

import Foundation
struct Item: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
}
