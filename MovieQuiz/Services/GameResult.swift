//
//  GameResult.swift
//  MovieQuiz
//
//  Created by Максим on 7/28/26.
//

import Foundation

struct GameResult {
    let correct: Int
    let total: Int
    let date: Date
    
    func isBetterThan(_ another: GameResult) -> Bool {
        correct > another.correct
    }
}
