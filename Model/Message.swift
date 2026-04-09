//
//  Message.swift
//  Google Message
//
//  Created by surajkumar on 03/04/26.
//

import Foundation
struct Message{
    var MessagerName:String
    var Message:String
    var NumberOfTimes:Int
    init(MessagerName: String, Message: String, NumberOfTimes: Int ) {
        self.MessagerName = MessagerName
        self.Message = Message
        self.NumberOfTimes = NumberOfTimes
    }
}
