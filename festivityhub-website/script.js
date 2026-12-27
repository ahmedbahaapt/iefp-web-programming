

// 1. Menu  Hambúrguer
function toggleMobileMenu() {
    const menuMobile = document.getElementById("menuMobile");
    const menuButton = document.getElementById("menuButton");
    

    const aberto = menuMobile.classList.toggle("open");
    menuButton.setAttribute("aria-expanded", aberto);
}

// Fechar menu ao clicar fora
document.addEventListener("click", function(event) {
    const menuMobile = document.getElementById("menuMobile");
    const menuButton = document.getElementById("menuButton");
    
    if (menuMobile && menuButton) {
        if (!menuMobile.contains(event.target) && !menuButton.contains(event.target)) {
            menuMobile.classList.remove("open");
            menuButton.setAttribute("aria-expanded", "false");
        }
    }
});


// 2. Galeria / Slideshow (Página Inicial)
let slideIndex = 1;

function mostrarSlides(n) {
    let slides = document.getElementsByClassName("slide");
    
    // Se não estiver na página inicial, abortar função
    if (slides.length === 0) return; 

    if (n > slides.length) { slideIndex = 1; }
    if (n < 1) { slideIndex = slides.length; }
    
    for (let i = 0; i < slides.length; i++) {
        slides[i].style.display = "none";
    }
    
    slides[slideIndex - 1].style.display = "block";
}

function mudarSlide(n) {
    mostrarSlides(slideIndex += n);
}


document.addEventListener("DOMContentLoaded", () => {
    mostrarSlides(slideIndex);
});


// 3. Temp para Prox. Evento (Página deEventos)
function iniciarTemporizador() {
    const displayTempo = document.getElementById("tempo-restante");
    if (!displayTempo) return; 

    // A Feira de Artesanato 
    const dataEvento = new Date("Nov 19, 2026 10:00:00").getTime();

    const intervalo = setInterval(function() {
        const agora = new Date().getTime();
        const distancia = dataEvento - agora;

        if (distancia < 0) {
            clearInterval(intervalo);
            displayTempo.innerHTML = "Evento a decorrer! (ou terminado)";
        } else {
            const dias = Math.floor(distancia / (1000 * 60 * 60 * 24));
            const horas = Math.floor((distancia % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutos = Math.floor((distancia % (1000 * 60 * 60)) / (1000 * 60));
            const segundos = Math.floor((distancia % (1000 * 60)) / 1000);

            displayTempo.innerHTML = dias + "d " + horas + "h " + minutos + "m " + segundos + "s ";
        }

        
    }, 1000);
}

document.addEventListener("DOMContentLoaded", iniciarTemporizador);


// 4. Validação do Formulário de Contacto
function validarFormulario(event) {
    event.preventDefault(); // Impede o envio automático

    const nome = document.getElementById("nome").value.trim();
    const email = document.getElementById("email").value.trim();
    const assunto = document.getElementById("assunto").value.trim();
    const mensagem = document.getElementById("mensagem").value.trim();
    const divErro = document.getElementById("mensagemErro");

    let camposEmFalta = [];

    if (nome === "") camposEmFalta.push("Nome");
    if (email === "") camposEmFalta.push("Email");
    if (assunto === "") camposEmFalta.push("Assunto");
    if (mensagem === "") camposEmFalta.push("Mensagem");

    if (camposEmFalta.length > 0) {
        divErro.style.display = "block";
        divErro.innerHTML = "Por favor preencha a informação em falta: " + camposEmFalta.join(", ") + ".";
    } else {
        divErro.style.display = "none";
        alert("Mensagem enviada com sucesso! Obrigado pelo contacto.");
        document.getElementById("formContacto").reset();
    }
}