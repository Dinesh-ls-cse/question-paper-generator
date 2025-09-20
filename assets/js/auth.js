// Handles authentication functionalities: login, registration, and logout

document.addEventListener("DOMContentLoaded", function () {
    // ✅ Toggle Password Visibility
    document.querySelectorAll(".toggle-password").forEach((btn) => {
        btn.addEventListener("click", function () {
            const passwordField = this.previousElementSibling;
            const type = passwordField.getAttribute("type") === "password" ? "text" : "password";
            passwordField.setAttribute("type", type);
            this.classList.toggle("fa-eye");
            this.classList.toggle("fa-eye-slash");
        });
    });

    // ✅ Handle Login Form Submission
    document.addEventListener("DOMContentLoaded", function () {
        const loginForm = document.querySelector("form[action='../api/login.php']");
        
        if (loginForm) {
            loginForm.addEventListener("submit", function (e) {
                e.preventDefault();
                
                const formData = new FormData(this);
                
                fetch("../api/login.php", {
                    method: "POST",
                    body: formData,
                })
                .then(response => response.json())
                .then(data => {
                    alert(data.message);
                    if (data.success) {
                        window.location.href = "../dashboard.html"; // Redirect after login
                    }
                })
                .catch(error => console.error("Error:", error));
            });
        }
    });
    
    

    // ✅ Handle Registration Form Submission
    document.addEventListener("DOMContentLoaded", function () {
        const registerForm = document.getElementById("register-form");
    
        if (registerForm) {
            registerForm.addEventListener("submit", function (e) {
                e.preventDefault();
    
                const formData = new FormData(this);
                formData.append("action", "register");
    
                if (document.getElementById("password").value !== document.getElementById("confirmPassword").value) {
                    alert("Passwords do not match!");
                    return;
                }
    
                fetch("../api/register.php", {
                    method: "POST",
                    body: formData,
                })
                    .then((response) => response.json())
                    .then((data) => {
                        alert(data.message);
                        if (data.success) {
                            window.location.href = "../dashboard.html"; // Redirect after registration
                        }
                    })
                    .catch((error) => console.error("Error:", error));
            });
        }
    });
    

    // ✅ Handle Logout Functionality
    const logoutBtn = document.getElementById("logout-btn");
    if (logoutBtn) {
        logoutBtn.addEventListener("click", function (e) {
            e.preventDefault();

            fetch("api/auth.php", {
                method: "POST",
                body: new URLSearchParams({ action: "logout" }),
            })
                .then((response) => response.json())
                .then((data) => {
                    alert(data.message);
                    if (data.success) {
                        window.location.href = "login.html"; // Redirect after logout
                    }
                })
                .catch((error) => console.error("Error:", error));
        });
    }
});
