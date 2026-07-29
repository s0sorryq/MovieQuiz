//
//  QuestionFactoryProtocol.swift
//  MovieQuiz
//
//  Created by Максим on 7/26/26.
//

import Foundation

protocol QuestionFactoryProtocol {
    func requestNextQuestion()
    func setup(delegate: QuestionFactoryDelegate)
}
