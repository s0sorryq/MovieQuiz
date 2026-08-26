import Foundation

protocol QuestionFactoryProtocol {
    func loadData()
    func requestNextQuestion()
    func setup(delegate: QuestionFactoryDelegate)
}
