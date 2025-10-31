const authModal = document.getElementById("authModal");
const modalTitle = document.getElementById("modalTitle");
const authAction = document.getElementById("authAction");
const nameField = document.getElementById("nameField");
const toggleAuth = document.getElementById("toggleAuth");

function showLogin() {
    modalTitle.textContent = "Login";
    authAction.value = "login";
    nameField.style.display = "none";
    nameField.required = false;
    toggleAuth.textContent = "Need an account? Sign Up";
    authModal.classList.add("open");
}

function showSignup() {
    modalTitle.textContent = "Sign Up";
    authAction.value = "signup";
    nameField.style.display = "block";
    nameField.required = true;
    toggleAuth.textContent = "Already have an account? Login";
    authModal.classList.add("open");
}

window.showLogin = showLogin;

document.addEventListener("DOMContentLoaded", () => {

    if (toggleAuth) {
        toggleAuth.onclick = () => {
            if (authAction.value === "login") showSignup();
            else showLogin();
        };
    }

    if (authModal) {
        authModal.onclick = (e) => {
            if (e.target === authModal) authModal.classList.remove("open");
        };
    }

    const menuBtn = document.getElementById("mobile-menu-btn");
    const navbar = document.getElementById("main-navbar");
    const navLinks = document.querySelectorAll(".nav-links a");

    if (menuBtn) {
        menuBtn.onclick = () => navbar.classList.toggle("active");
    }

    navLinks.forEach(link => {
        link.onclick = () => navbar.classList.remove("active");
    });

    const backBtn = document.getElementById("backToTopBtn");
    if (backBtn) {
        window.addEventListener("scroll", () => {
            if (window.scrollY > 300) backBtn.classList.add("visible");
            else backBtn.classList.remove("visible");
        });

        backBtn.onclick = () => window.scrollTo({
            top: 0,
            behavior: "smooth"
        });
    }

    // hero section auto slider
    const heroSlides = document.querySelectorAll(".hero-slide");
    let h = 0;
    if (heroSlides.length > 0) {
        setInterval(() => {
            heroSlides[h].classList.remove("active");
            h = (h + 1) % heroSlides.length;
            heroSlides[h].classList.add("active");
        }, 5000);
    }

    // testimonial slider
    const slides = document.querySelectorAll(".testimonial-slide");
    const dots = document.querySelectorAll(".testimonial-nav .dot");
    let i = 0, slideInt;

    function showSlide(n) {
        slides.forEach(s => s.classList.remove("active"));
        dots.forEach(d => d.classList.remove("active"));
        i = (n + slides.length) % slides.length;
        slides[i].classList.add("active");
        dots[i].classList.add("active");
    }

    function start() {
        clearInterval(slideInt);
        slideInt = setInterval(() => showSlide(i + 1), 4000);
    }

    dots.forEach((dot, index) => {
        dot.onclick = () => {
            showSlide(index);
            start();
        };
    });

    if (slides.length > 0) {
        showSlide(i);
        start();
    }
});
