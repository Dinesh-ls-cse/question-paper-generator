document.addEventListener("DOMContentLoaded", function () {
    // Fetch subjects dynamically from generate_paper.php
    fetch("generate_paper.php?fetch_subjects=true")
        .then(response => response.json())
        .then(data => {
            let subjectSelect = document.getElementById("paperSubject");
            subjectSelect.innerHTML = '<option value="">Select Subject</option>';
            data.forEach(subject => {
                let option = document.createElement("option");
                option.value = subject;
                option.textContent = subject;
                subjectSelect.appendChild(option);
            });
        })
        .catch(error => console.error("Error loading subjects:", error));

    // Validate difficulty distribution
    document.querySelectorAll(".difficulty-sliders input").forEach(input => {
        input.addEventListener("input", function () {
            let easy = parseInt(document.getElementById("easyPercentage").value);
            let medium = parseInt(document.getElementById("mediumPercentage").value);
            let hard = parseInt(document.getElementById("hardPercentage").value);
            let total = easy + medium + hard;

            if (total !== 100) {
                document.getElementById("percentageError").textContent = "Total must be 100%.";
            } else {
                document.getElementById("percentageError").textContent = "";
            }
        });
    });

    // Validate question type distribution
    document.querySelectorAll(".question-types input").forEach(input => {
        input.addEventListener("input", function () {
            let mcq = parseInt(document.getElementById("mcqPercentage").value);
            let short = parseInt(document.getElementById("shortPercentage").value);
            let long = parseInt(document.getElementById("longPercentage").value);
            let total = mcq + short + long;

            if (total !== 100) {
                document.getElementById("typeError").textContent = "Total must be 100%.";
            } else {
                document.getElementById("typeError").textContent = "";
            }
        });
    });

    // Handle form submission and display preview
    document.getElementById("generateForm").addEventListener("submit", function (event) {
        event.preventDefault();

        let formData = new FormData(this);

        fetch("generate_paper.php", {
            method: "POST",
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                loadGeneratedPaper(data.paper_id);
            } else {
                console.error("Error:", data.error);
            }
        })
        .catch(error => console.error("Error:", error));
    });

    function loadGeneratedPaper(paperId) {
        fetch(`view_paper.php?paper_id=${paperId}`)
        .then(response => response.text())
        .then(html => {
            document.getElementById("paperPreview").innerHTML = html;
            document.getElementById("paperActions").style.display = "flex";
        })
        .catch(error => console.error("Error loading paper:", error));
    }
});
