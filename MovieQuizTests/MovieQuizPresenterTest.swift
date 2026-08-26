import XCTest
@testable import MovieQuiz

final class MovieQuizViewControllerMock: MovieQuizViewControllerProtocol {
    private(set) var lastStepModel: QuizStepViewModel?
    
    func show(quiz step: QuizStepViewModel) {
        lastStepModel = step
    }
    
    func show(quiz result: QuizResultsViewModel) {
        
    }
    
    func highlightImageBorder(isCorrectAnswer: Bool) {
        
    }
    
    func showLoadingIndicator() {
        
    }
    
    func hideLoadingIndicator() {
        
    }
    
    func showNetworkError(message: String) {
        
    }
}

final class MovieQuizPresenterTests: XCTestCase {
    
    func testPresenterConvertModel() throws {
        let viewControllerMock = MovieQuizViewControllerMock()
        let questionFactory = QuestionFactory(
            moviesLoader: MoviesLoader(),
            delegate: nil
        )
        let statisticService = StatisticService()
        
        let sut = MovieQuizPresenter(
            viewController: viewControllerMock,
            questionFactory: questionFactory,
            statisticService: statisticService
        )
        
        let emptyData = Data()
        let question = QuizQuestion(
            imageData: emptyData,
            text: "Question Text",
            correctAnswer: true
        )
        
        let viewModel = sut.convert(model: question)
        
        XCTAssertEqual(viewModel.image, emptyData)
        XCTAssertEqual(viewModel.question, "Question Text")
        XCTAssertEqual(viewModel.questionNumber, "1/10")
    }
}
