//
//  AlertModel.swift
//  MovieQuiz
//
//  Created by Максим on 7/28/26.
//

import Foundation

struct AlertModel {
    var title: String
    var message: String
    var buttonText: String
    var completion: () -> Void
} 
