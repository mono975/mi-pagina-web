document.addEventListener('DOMContentLoaded', function() {
    const button = document.getElementById('demoButton');
    const output = document.getElementById('output');
    
    button.addEventListener('click', function() {
        output.style.display = 'block';
        output.innerHTML = '<p>¡Funciona! Has hecho clic en el botón. Esta es una demostración de mi capacidad para crear contenido interactivo.</p>';
        
        // Agregar efecto visual
        button.textContent = '¡Gracias por hacer clic!';
        button.style.backgroundColor = '#27ae60';
    });
    
    console.log('Demostración cargada correctamente');
});