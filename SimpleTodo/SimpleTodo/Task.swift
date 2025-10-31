import Foundation

struct Task: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var title: String
    var notes: String?
    var isDone: Bool = false
    var createdAt: Date = Date()
}
//
//  Task.swift
//  SimpleTodo
//
//  Created by SATYA ALUGOLU on 31/10/25.
//

