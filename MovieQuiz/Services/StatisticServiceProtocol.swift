//
//  StatisticServiceProtocol.swift
//  MovieQuiz
//
//  Created by Максим on 7/28/26.
//

import Foundation

protocol StatisticServiceProtocol {
    var gamesCount: Int { get }
    var bestGame: GameResult { get }
    var totalAccuracy: Double { get }
    
    func store(correct count: Int, total amount: Int)
}

