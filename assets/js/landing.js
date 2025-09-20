document.addEventListener("DOMContentLoaded", function () {
    // Mobile Menu Toggle
    const menuToggle = document.querySelector(".mobile-menu-toggle");
    const navMenu = document.querySelector(".landing-nav ul");

    if (menuToggle && navMenu) {
        menuToggle.addEventListener("click", function () {
            navMenu.classList.toggle("active");
        });
    }

    // Smooth Scrolling for Navigation Links
    const navLinks = document.querySelectorAll(".landing-nav ul li a");

    navLinks.forEach(link => {
        link.addEventListener("click", function (event) {
            if (this.hash !== "") {
                event.preventDefault();
                const hash = this.hash;
                document.querySelector(hash).scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });
            }
        });
    });

    // Contact Form Submission
    const contactForm = document.getElementById("contactForm");

if (contactForm) {
    contactForm.addEventListener("submit", function (event) {
        event.preventDefault();

        const formData = new FormData(contactForm);

        fetch("api/contact.php", {
            method: "POST",
            body: formData
        })
        .then(response => response.text())
        .then(message => {
            alert(message);
            contactForm.reset();
        })
        .catch(error => console.error("Error:", error));
    });
}


    // Animated Text Effect
    const animatedText = document.querySelector(".animated-text");
    if (animatedText) {
        let text = animatedText.innerText;
        animatedText.innerText = "";
        let index = 0;

        function typeEffect() {
            if (index < text.length) {
                animatedText.innerHTML += text.charAt(index);
                index++;
                setTimeout(typeEffect, 50);
            }
        }
        typeEffect();
    }
});
