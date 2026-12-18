document.addEventListener("DOMContentLoaded", function () {
	initTabs();
	initSearchFilters();
	initExamPage();
});

function initTabs() {
	var tabButtons = document.querySelectorAll("[data-tab-target]");
	if (!tabButtons.length) {
		return;
	}

	function activateTab(targetId) {
		tabButtons.forEach(function (btn) {
			btn.classList.toggle("active", btn.getAttribute("data-tab-target") === targetId);
		});
		document.querySelectorAll(".tab-panel").forEach(function (panel) {
			panel.classList.toggle("active", panel.id === targetId);
		});
	}

	tabButtons.forEach(function (btn) {
		btn.addEventListener("click", function () {
			var target = btn.getAttribute("data-tab-target");
			activateTab(target);
		});
	});
}

function initSearchFilters() {
	var inputs = document.querySelectorAll("[data-filter-list]");
	inputs.forEach(function (input) {
		var containerSelector = input.getAttribute("data-filter-list");
		var itemSelector = input.getAttribute("data-filter-item") || ".filter-item";
		input.addEventListener("input", function () {
			var query = input.value.trim().toLowerCase();
			var container = document.querySelector(containerSelector);
			if (!container) {
				return;
			}
			container.querySelectorAll(itemSelector).forEach(function (item) {
				var text = item.textContent.toLowerCase();
				item.style.display = text.indexOf(query) !== -1 ? "" : "none";
			});
		});
	});
}

function initExamPage() {
	var examForm = document.getElementById("examForm");
	if (!examForm) {
		return;
	}

	var totalQuestions = parseInt(examForm.getAttribute("data-total-questions") || "0", 10);
	var durationSeconds = parseInt(examForm.getAttribute("data-duration-seconds") || "300", 10);
	var timerEl = document.getElementById("examTimer");
	var answeredEl = document.getElementById("answeredCount");
	var isSubmitting = false;

	function updateAnsweredState() {
		var answered = 0;
		var cards = examForm.querySelectorAll(".question-card");
		cards.forEach(function (card) {
			var qId = card.getAttribute("data-question-id");
			var checked = card.querySelector('input[type="radio"]:checked');
			var paletteBtn = document.querySelector('.palette-btn[data-palette-id="' + qId + '"]');

			card.querySelectorAll(".option-item").forEach(function (opt) {
				var radio = opt.querySelector('input[type="radio"]');
				opt.classList.toggle("selected", Boolean(radio && radio.checked));
			});

			if (checked) {
				answered++;
				if (paletteBtn) {
					paletteBtn.classList.add("answered");
				}
			} else if (paletteBtn) {
				paletteBtn.classList.remove("answered");
			}
		});

		if (answeredEl) {
			answeredEl.textContent = answered + " / " + totalQuestions;
		}
		return answered;
	}

	examForm.addEventListener("change", updateAnsweredState);
	updateAnsweredState();

	document.querySelectorAll(".palette-btn").forEach(function (btn) {
		btn.addEventListener("click", function () {
			var qId = btn.getAttribute("data-palette-id");
			var targetCard = document.getElementById("question-" + qId);
			if (targetCard) {
				targetCard.scrollIntoView({ behavior: "smooth", block: "start" });
			}
		});
	});

	function formatTime(secs) {
		var mins = Math.floor(secs / 60);
		var rem = secs % 60;
		return (mins < 10 ? "0" : "") + mins + ":" + (rem < 10 ? "0" : "") + rem;
	}

	if (timerEl && totalQuestions > 0) {
		var remaining = durationSeconds;
		timerEl.textContent = formatTime(remaining);

		var intervalId = setInterval(function () {
			remaining--;
			if (remaining <= 60) {
				timerEl.classList.add("timer-low");
			}
			if (remaining <= 0) {
				clearInterval(intervalId);
				timerEl.textContent = "00:00";
				isSubmitting = true;
				examForm.submit();
				return;
			}
			timerEl.textContent = formatTime(remaining);
		}, 1000);
	}

	examForm.addEventListener("submit", function (e) {
		if (isSubmitting) {
			return;
		}
		var answered = updateAnsweredState();
		var msg = answered < totalQuestions
			? "You have answered " + answered + " of " + totalQuestions + " questions. Submit anyway?"
			: "Submit your exam now? You cannot change answers after submission.";
		if (!window.confirm(msg)) {
			e.preventDefault();
			return;
		}
		isSubmitting = true;
	});
}
