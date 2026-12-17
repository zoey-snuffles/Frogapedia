/* display start div before viewing the quiz question */

function startQuiz() {
    document.getElementById("quizStart").style.display = "none";
    document.getElementById("quizQuestions").style.display = "block";
}

function exitQuiz() {
    document.getElementById("quizQuestions").style.display = "none";
    document.getElementById("quizStart").style.display = "block";
}