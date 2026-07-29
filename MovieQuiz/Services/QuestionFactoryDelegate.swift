//
//  QuestionFactoryDelegate.swift
//  MovieQuiz
//
//  Created by Максим on 7/28/26.
//

import Foundation

protocol QuestionFactoryDelegate: AnyObject {
    func didReceiveNextQuestion(question: QuizQuestion?)
}
