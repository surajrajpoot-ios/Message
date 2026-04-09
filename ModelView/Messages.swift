//
//  Messages.swift
//  Google Message
//
//  Created by surajkumar on 05/04/26.
//

import Foundation
import SwiftUI
internal import Combine
class Messages:ObservableObject {
 @Published var messages: [Message] = [
        Message(MessagerName: "Abhishek chahar", Message: "Aaj kya banega khane main", NumberOfTimes: 3),
        Message(MessagerName: "Shubham", Message: "Mere Room per aaja na khana khane ke liye or aate samay ek liter tel lete aana hain per gaol", NumberOfTimes: 4),
        Message(MessagerName: "Gillu Kaliya", Message: "ham per hona chaiye case", NumberOfTimes: 1),
        Message(MessagerName: "Dream 11", Message: "enrol by one rupees to get a chance to win", NumberOfTimes: 7),
        Message(MessagerName: "Abhishek chahar", Message: "Aaj kya banega khane main", NumberOfTimes: 8),
        Message(MessagerName: "Shubham", Message: "Mere Room per aaja na khana khane ke liye or aate samay ek liter tel lete aana hain per gaol", NumberOfTimes: 4),
        Message(MessagerName: "Gillu Kaliya", Message: "ham per hona chaiye case", NumberOfTimes: 8),
        Message(MessagerName: "Dream 11", Message: "enrol by one rupees to get a chance to win", NumberOfTimes: 9),
        Message(MessagerName: "Abhishek chahar", Message: "Aaj kya banega khane main", NumberOfTimes: 7),
        Message(MessagerName: "Shubham", Message: "Mere Room per aaja na khana khane ke liye or aate samay ek liter tel lete aana hain per gaol", NumberOfTimes: 12),
        Message(MessagerName: "Gillu Kaliya", Message: "ham per hona chaiye case", NumberOfTimes: 34),
        Message(MessagerName: "Dream 11", Message: "enrol by one rupees to get a chance to win", NumberOfTimes: 23)
    ]
   
    func insertMessage(messagerName: String, message: String, numberOfTimes: Int) {
        messages.insert(Message(MessagerName: messagerName, Message: message, NumberOfTimes: numberOfTimes), at: 0)
    }
}
