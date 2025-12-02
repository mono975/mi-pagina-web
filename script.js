let count = 0;
const countElement = document.getElementById('count');
const incrementButton = document.getElementById('increment');
const decrementButton = document.getElementById('decrement');
const resetButton = document.getElementById('reset');

function updateCount() {
    countElement.textContent = count;
    
    // Cambiar color según el valor
    if (count > 0) {
        countElement.style.color = '#2c5530';
    } else if (count < 0) {
        countElement.style.color = '#c62828';
    } else {
        countElement.style.color = '#2c5530';
    }
}

incrementButton.addEventListener('click', () => {
    count++;
    updateCount();
});

decrementButton.addEventListener('click', () => {
    count--;
    updateCount();
});

resetButton.addEventListener('click', () => {
    count = 0;
    updateCount();
});

// Inicializar
updateCount();