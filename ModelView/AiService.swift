//
//  AiService.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//


import Foundation
class AIService {
    private let apiKey = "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"
    func sendMessage(prompt: String, completion: @escaping (String) -> Void) {
        guard let url = URL(string: "https://openrouter.ai/api/v1/chat/completions") else { return }
        let body: [String: Any] = [
            "model": "meta-llama/llama-3-8b-instruct:free",
                    "messages":[
                        ["role": "user", "content": prompt]]
                ]
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("https://yourapp.com", forHTTPHeaderField: "HTTP-Referer")
        request.addValue("MyiOSApp", forHTTPHeaderField: "X-Title")
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard let data = data, error == nil else {
                completion("Error: API failed")
                return
            }
            print(String(data: data, encoding: .utf8) ?? "No response")
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]{
                    
                    if let error = json["error"] as? [String: Any],
                               let message = error["message"] as? String {
                                completion("Error: \(message)")
                                return
                            }
                    if let choices = json["choices"] as? [[String: Any]],
                               let first = choices.first,
                               let message = first["message"] as? [String: Any],
                               let content = message["content"] as? String {
                                
                                completion(content.trimmingCharacters(in: .whitespacesAndNewlines))
                            } else {
                                completion("Error: Invalid response format")
                            }
                        }
                    } catch {
                        completion("Error: \(error.localizedDescription)")
                    }
        }.resume()
    }
}
