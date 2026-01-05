import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "feedback", "correctFeedback", "incorrectFeedback", "correctAnswer", "hintText", "currentWord"]
  static values = {
    correctAnswer: String,
    wordId: Number
  }

  connect() {
    this.currentQuestionIndex = 0
    this.questions = JSON.parse(this.element.dataset.questions)
    this.showQuestion(0)
  }

  showQuestion(index) {
    if (index >= this.questions.length) {
      this.showCompletion()
      return
    }

    this.currentQuestionIndex = index
    const question = this.questions[index]

    this.correctAnswerValue = question.spanish
    this.wordIdValue = question.id

    this.currentWordTarget.textContent = question.english
    this.inputTarget.value = ""
    this.inputTarget.disabled = false
    this.inputTarget.classList.remove('border-green-300', 'bg-green-50', 'border-red-300', 'bg-red-50')
    this.inputTarget.classList.add('border-gray-300')
    this.feedbackTarget.classList.add('hidden')
    this.correctFeedbackTarget.classList.add('hidden')
    this.incorrectFeedbackTarget.classList.add('hidden')
    this.hintTextTarget.classList.remove('hidden')
    this.inputTarget.focus()
  }

  checkAnswer(event) {
    if (event.key === 'Enter') {
      event.preventDefault()
      const userAnswer = this.inputTarget.value.trim().toLowerCase()
      const correctAnswer = this.correctAnswerValue.toLowerCase()

      this.feedbackTarget.classList.remove('hidden')
      this.hintTextTarget.classList.add('hidden')

      if (userAnswer === correctAnswer) {
        this.showCorrectFeedback()
        setTimeout(() => {
          this.currentQuestionIndex++
          this.showQuestion(this.currentQuestionIndex)
        }, 1500)
      } else {
        this.showIncorrectFeedback()
        setTimeout(() => {
          this.showQuestion(this.currentQuestionIndex)
        }, 2500)
      }
    }
  }

  showCorrectFeedback() {
    this.correctFeedbackTarget.classList.remove('hidden')
    this.incorrectFeedbackTarget.classList.add('hidden')
    this.inputTarget.classList.remove('border-red-300', 'bg-red-50', 'border-gray-300')
    this.inputTarget.classList.add('border-green-300', 'bg-green-50')
    this.inputTarget.disabled = true
  }

  showIncorrectFeedback() {
    this.incorrectFeedbackTarget.classList.remove('hidden')
    this.correctFeedbackTarget.classList.add('hidden')
    this.correctAnswerTarget.textContent = this.correctAnswerValue
    this.inputTarget.classList.remove('border-green-300', 'bg-green-50', 'border-gray-300')
    this.inputTarget.classList.add('border-red-300', 'bg-red-50')
  }

  showCompletion() {
    this.element.innerHTML = `
      <div class="bg-white rounded-lg shadow-md p-8 text-center">
        <div class="text-6xl mb-4">🎉</div>
        <h2 class="text-3xl font-bold text-green-600 mb-4">Congratulations!</h2>
        <p class="text-gray-700 text-lg mb-6">You've completed all the words in this part!</p>
        <a href="/" class="inline-block px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition">
          Back to Categories
        </a>
      </div>
    `
  }
}
