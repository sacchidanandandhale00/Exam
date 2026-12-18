package com.exam.model;

public class ExamReviewItem {
	private final Question question;
	private final String selectedOption;
	private final boolean correct;

	public ExamReviewItem(Question question, String selectedOption, boolean correct) {
		this.question = question;
		this.selectedOption = selectedOption;
		this.correct = correct;
	}

	public Question getQuestion() {
		return question;
	}

	public String getSelectedOption() {
		return selectedOption;
	}

	public boolean isCorrect() {
		return correct;
	}
}
