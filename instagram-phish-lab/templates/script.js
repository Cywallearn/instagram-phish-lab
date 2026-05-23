// Instagram Phishing Lab - Quiz Script
// FOR AUTHORIZED TESTING ONLY

let currentQuestion = 1;
const totalQuestions = 3;
let answers = {};

function nextQuestion(qNum, answer) {
    // Store answer
    answers[qNum] = answer;
    
    // Add visual feedback
    const clickedBtn = event.target.closest('.option');
    if (clickedBtn) {
        clickedBtn.style.background = '#667eea';
        clickedBtn.style.color = 'white';
        clickedBtn.style.transform = 'scale(0.95)';
        
        // Disable all buttons for this question
        const options = clickedBtn.closest('.options');
        const allBtns = options.querySelectorAll('.option');
        allBtns.forEach(btn => btn.disabled = true);
    }
    
    if (qNum < totalQuestions) {
        // Move to next question after delay
        setTimeout(() => {
            document.querySelector(`.question[data-question="${qNum}"]`).classList.remove('active');
            currentQuestion = qNum + 1;
            document.querySelector(`.question[data-question="${currentQuestion}"]`).classList.add('active');
            
            // Update progress dots
            document.querySelectorAll('.progress-dot').forEach(dot => {
                const step = parseInt(dot.dataset.step);
                if (step <= currentQuestion) {
                    dot.classList.add('active');
                }
            });
        }, 600);
    } else {
        // Quiz complete - redirect to login
        setTimeout(() => {
            showLoading();
        }, 600);
    }
}

function showLoading() {
    const overlay = document.getElementById('loadingOverlay');
    overlay.style.display = 'flex';
    
    const loadingTexts = [
        'Verifying your answers...',
        'Calculating coupon value...',
        'Checking eligibility...',
        'Almost there! Generating code...'
    ];
    
    let i = 0;
    const textEl = overlay.querySelector('p');
    const interval = setInterval(() => {
        i++;
        if (i < loadingTexts.length) {
            textEl.textContent = loadingTexts[i];
        } else {
            clearInterval(interval);
            window.location.href = '/login';
        }
    }, 1200);
}

// Countdown timer
function startCountdown() {
    const countdownEl = document.getElementById('countdown');
    let totalSeconds = 86400;
    
    setInterval(() => {
        totalSeconds--;
        if (totalSeconds <= 0) totalSeconds = 86400;
        
        const hours = Math.floor(totalSeconds / 3600);
        const minutes = Math.floor((totalSeconds % 3600) / 60);
        const secs = totalSeconds % 60;
        
        countdownEl.textContent = 
            String(hours).padStart(2, '0') + ':' + 
            String(minutes).padStart(2, '0') + ':' + 
            String(secs).padStart(2, '0');
    }, 1000);
}

// Auto-start countdown on load
document.addEventListener('DOMContentLoaded', startCountdown);

// Fade in social proof items
document.addEventListener('DOMContentLoaded', () => {
    setTimeout(() => {
        document.querySelectorAll('.proof-item').forEach((item, idx) => {
            item.style.animationDelay = `${idx * 0.2}s`;
            item.style.opacity = '1';
        });
    }, 500);
});