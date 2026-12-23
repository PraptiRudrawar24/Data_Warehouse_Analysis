function scrollToSection(id) {
    document.getElementById(id).scrollIntoView({ behavior: 'smooth' });
}

function clearForm() {
    document.getElementById('contactForm').reset();
}
