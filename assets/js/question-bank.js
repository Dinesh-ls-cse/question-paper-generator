document.addEventListener("DOMContentLoaded", () => {
  // Check if user is logged in
  const isLoggedIn = localStorage.getItem("isLoggedIn")
  if (!isLoggedIn) {
    window.location.href = "login.html"
    return
  }

  // Initialize UI
  initializeUI()

  // Load questions
  loadQuestions()

  // Load subjects and topics for filters
  loadSubjectsAndTopics()

  // Set up event listeners
  setupEventListeners()
})

function initializeUI() {
  // Display user name
  const sidebarUserName = document.getElementById("sidebarUserName")
  const userRole = document.getElementById("userRole")

  if (sidebarUserName) {
    sidebarUserName.textContent = localStorage.getItem("userName") || "Teacher"
  }

  if (userRole) {
    userRole.textContent = localStorage.getItem("userRole") || "Teacher"
  }

  // Check if dark mode is enabled
  const isDarkMode = localStorage.getItem("darkMode") === "true"
  if (isDarkMode) {
    document.body.classList.add("dark")
    const themeToggle = document.getElementById("themeToggle")
    if (themeToggle) {
      themeToggle.innerHTML = '<i class="fas fa-sun"></i>'
    }
  }
}

function setupEventListeners() {
    // Toggle sidebar
    const toggleSidebar = document.querySelector('.toggle-sidebar');
    if (toggleSidebar) {
        toggleSidebar.addEventListener('click', () => {
            const sidebar = document.querySelector('.sidebar');
            sidebar.classList.toggle('expanded');
        });
    }
    
    // Toggle theme
    const themeToggle = document.getElementById('themeToggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', () => {
            document.body.classList.toggle('dark');
            const isDark = document.body.classList.contains('dark');
            localStorage.setItem('darkMode', isDark);
            
            if (isDark) {
                themeToggle.innerHTML = '<i class="fas fa-sun"></i>';
            } else {
                themeToggle.innerHTML = '<i class="fas fa-moon"></i>';
            }
        });
    }
    
    // Add Question Button
    const addQuestionBtn = document.getElementById('addQuestionBtn');
    if (addQuestionBtn) {
        addQuestionBtn.addEventListener('click', () => {
            openQuestionModal();
        });
    }
    
    // Import Questions Button
    const importQuestionsBtn = document.getElementById('importQuestionsBtn');
    if (importQuestionsBtn) {
        importQuestionsBtn.addEventListener('click', () => {
            openImportModal();
        });
    }
    
    // Export Questions Button
    const exportQuestionsBtn = document.getElementById('exportQuestionsBtn');
    if (exportQuestionsBtn) {
        exportQuestionsBtn.addEventListener('click', () => {
            exportQuestions();
        });
    }
    
    // Close Modals
    const closeButtons = document.querySelectorAll('.close');
    closeButtons.forEach(button => {
        button.addEventListener('click', function() {
            const modal = this.closest('.modal');
            closeModal(modal);
        });
    });
    
    // Cancel buttons in modals
const cancelButtons = document.querySelectorAll('[data-dismiss="modal"]');
cancelButtons.forEach(button => {
    button.addEventListener('click', function() {
        const modal = this.closest('.modal');
        closeModal(modal);
    });
});

    
    // Question Type Change
    const questionType = document.getElementById('questionType');
    if (questionType) {
        questionType.addEventListener('change', () => {
            toggleMcqOptions();
        });
    }
    
    // Add Option Button
    const addOptionBtn = document.getElementById('addOptionBtn');
    if (addOptionBtn) {
        addOptionBtn.addEventListener('click', () => {
            addMcqOption();
        });
    }
    
    // Question Form Submit
    const questionForm = document.getElementById('questionForm');
    if (questionForm) {
        questionForm.addEventListener('submit', (e) => {
            e.preventDefault();
            saveQuestion();
        });
    }
    
    // File Import Form Submit
    const fileImportForm = document.getElementById('fileImportForm');
    if (fileImportForm) {
        fileImportForm.addEventListener('submit', (e) => {
            e.preventDefault();
            importQuestionsFromFile();
        });
    }
    
    // Bulk Text Form Submit
    const bulkTextForm = document.getElementById('bulkTextForm');
    if (bulkTextForm) {
        bulkTextForm.addEventListener('submit', (e) => {
            e.preventDefault();
            importQuestionsFromText();
        });
    }
    
    // Import Tabs
    const tabButtons = document.querySelectorAll('.tab-btn');
    tabButtons.forEach(button => {
        button.addEventListener('click', function() {
            const tabId = this.getAttribute('data-tab');
            
            // Remove active class from all tabs and buttons
            document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
            document.querySelectorAll('.tab-pane').forEach(pane => pane.classList.remove('active'));
            
            // Add active class to current tab and button
            this.classList.add('active');
            document.getElementById(tabId).classList.add('active');
        });
    });
    
    // File Input Change
    const importFile = document.getElementById('importFile');
    if (importFile) {
        importFile.addEventListener('change', function() {
            const fileName = document.getElementById('fileName');
            if (this.files.length > 0) {
                fileName.textContent = this.files[0].name;
            } else {
                fileName.textContent = 'No file chosen';
            }
        });
    }
    
    // Filter Change Events
    const filterInputs = document.querySelectorAll('#subjectFilter, #topicFilter, #difficultyFilter, #typeFilter');
    filterInputs.forEach(input => {
        input.addEventListener('change', () => {
            loadQuestions();
        });
    });
    
    // Search Button
    const searchBtn = document.getElementById('searchBtn');
    if (searchBtn) {
        searchBtn.addEventListener('click', () => {
            loadQuestions();
        });
    }
    
    // Clear Filters Button
    const clearFiltersBtn = document.getElementById('clearFiltersBtn');
    if (clearFiltersBtn) {
        clearFiltersBtn.addEventListener('click', () => {
            document.getElementById('subjectFilter').value = '';
            document.getElementById('topicFilter').value = '';
            document.getElementById('difficultyFilter').value = '';
            document.getElementById('typeFilter').value = '';
            document.getElementById('searchQuestion').value = '';
            loadQuestions();
        });
    }
    
    // Sort Questions
    const sortQuestions = document.getElementById('sortQuestions');
    if (sortQuestions) {
        sortQuestions.addEventListener('change', () => {
            loadQuestions();
        });
    }
    
    // View Toggle
    const viewButtons = document.querySelectorAll('.view-btn');
    viewButtons.forEach(button => {
        button.addEventListener('click', function() {
            const view = this.getAttribute('data-view');
            
            // Remove active class from all view buttons
            document.querySelectorAll('.view-btn').forEach(btn => btn.classList.remove('active'));
            
            // Add active class to current view button
            this.classList.add('active');
            
            // Update the questions list view
            const questionsList = document.getElementById('questionsList');
            questionsList.className = 'questions-list';
            questionsList.classList.add(view + '-view');
            
            // Save the view preference
            localStorage.setItem('questionsView', view);
        });
    });
    
    // Pagination
    const prevPage = document.getElementById('prevPage');
    const nextPage = document.getElementById('nextPage');
    
    if (prevPage) {
        prevPage.addEventListener('click', () => {
            const currentPage = Number.parseInt(document.getElementById('currentPage').textContent);
            if (currentPage > 1) {
                changePage(currentPage - 1);
            }
        });
    }
    
    if (nextPage) {
        nextPage.addEventListener('click', () => {
            const currentPage = Number.parseInt(document.getElementById('currentPage').textContent);
            const totalPages = Number.parseInt(document.getElementById('totalPages').textContent);
            if (currentPage < totalPages) {
                changePage(currentPage + 1);
            }
        });
    }
}

function loadQuestions(page = 1) {
    const userId = localStorage.getItem('userId');
    const questionsList = document.getElementById('questionsList');
    const subjectFilter = document.getElementById('subjectFilter').value;
    const topicFilter = document.getElementById('topicFilter').value;
    const difficultyFilter = document.getElementById('difficultyFilter').value;
    const typeFilter = document.getElementById('typeFilter').value;
    const searchQuery = document.getElementById('searchQuestion').value;
    const sortBy = document.getElementById('sortQuestions').value;
    
    // Show loading state
    questionsList.innerHTML = '<div class="loading"><i class="fas fa-spinner fa-spin"></i> Loading questions...</div>';
    
    // Fetch questions from the server
    fetch(`api/questions.php?action=getQuestions&userId=${userId}&subject=${subjectFilter}&topic=${topicFilter}&difficulty=${difficultyFilter}&type=${typeFilter}&search=${searchQuery}&sort=${sortBy}&page=${page}`)
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Update question count
                document.getElementById('questionCount').textContent = data.total || 0;
                
                // Update pagination
                document.getElementById('currentPage').textContent = data.currentPage;
                document.getElementById('totalPages').textContent = data.totalPages;
                
                // Enable/disable pagination buttons
                document.getElementById('prevPage').disabled = data.currentPage <= 1;
                document.getElementById('nextPage').disabled = data.currentPage >= data.totalPages;
                
                // Check if there are questions
                if (data.questions.length > 0) {
                    // Get the current view
                    const view = localStorage.getItem('questionsView') || 'list';
                    questionsList.className = 'questions-list ' + view + '-view';
                    
                    // Clear the questions list
                    questionsList.innerHTML = '';
                    
                    // Add each question to the list with animation
                    data.questions.forEach((question, index) => {
                        const questionItem = createQuestionItem(question, index);
                        questionsList.appendChild(questionItem);
                    });
                } else {
                    questionsList.innerHTML = '<p class="no-questions">No questions found. Add some questions to get started.</p>';
                }
            } else {
                console.error('Error loading questions:', data.message);
                questionsList.innerHTML = '<p class="no-questions">Error loading questions. Please try again.</p>';
            }
        })
        .catch(error => {
            console.error('Error:', error);
            questionsList.innerHTML = '<p class="no-questions">Error loading questions. Please try again.</p>';
        });
}

function createQuestionItem(question, index) {
    const questionItem = document.createElement('div');
    questionItem.className = 'question-item';
    questionItem.style.opacity = '0';
    questionItem.style.transform = 'translateY(20px)';
    
    // Format difficulty badge
    let difficultyBadge = '';
    switch (question.difficulty) {
        case 'easy':
            difficultyBadge = '<span class="badge easy">Easy</span>';
            break;
        case 'medium':
            difficultyBadge = '<span class="badge medium">Medium</span>';
            break;
        case 'hard':
            difficultyBadge = '<span class="badge hard">Hard</span>';
            break;
    }
    
    // Format question type badge
    let typeBadge = '';
    switch (question.type) {
        case 'mcq':
            typeBadge = '<span class="badge mcq">MCQ</span>';
            break;
        case 'short':
            typeBadge = '<span class="badge short">Short</span>';
            break;
        case 'long':
            typeBadge = '<span class="badge long">Long</span>';
            break;
    }
    
    // Format options for MCQ
    let optionsHtml = '';
    if (question.type === 'mcq' && question.options) {
        optionsHtml = '<div class="question-options"><ol type="a">';
        question.options.forEach((option, index) => {
            const isCorrect = index === Number.parseInt(question.correctOption) ? ' <span class="correct-option"><i class="fas fa-check-circle"></i></span>' : '';
            optionsHtml += `<li>${option}${isCorrect}</li>`;
        });
        optionsHtml += '</ol></div>';
    }
    
    // Format tags
    let tagsHtml = '';
    if (question.tags) {
        const tags = question.tags.split(',');
        tagsHtml = '<div class="question-tags">';
        tags.forEach(tag => {
            tagsHtml += `<span class="tag">${tag.trim()}</span>`;
        });
        tagsHtml += '</div>';
    }
    
    questionItem.innerHTML = `
        <div class="question-header">
            <div class="question-meta">
                <div class="question-subject">${question.subject}</div>
                <div class="question-topic">${question.topic}</div>
                <div class="question-marks">${question.marks} marks</div>
                ${difficultyBadge}
                ${typeBadge}
            </div>
            <div class="question-actions">
                <button class="btn outline btn-sm" onclick="editQuestion(${question.id})">
                    <i class="fas fa-edit"></i> Edit
                </button>
                <button class="btn outline btn-sm" onclick="duplicateQuestion(${question.id})">
                    <i class="fas fa-copy"></i> Duplicate
                </button>
                <button class="btn danger btn-sm" onclick="deleteQuestion(${question.id})">
                    <i class="fas fa-trash-alt"></i> Delete
                </button>
            </div>
        </div>
        <div class="question-content">
            <div class="question-text">${question.question}</div>
            ${optionsHtml}
            ${question.answer ? `<div class="question-answer"><strong>Answer:</strong> ${question.answer}</div>` : ''}
            ${tagsHtml}
        </div>
    `;
    
    // Animate the question item
    setTimeout(() => {
        questionItem.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
        questionItem.style.opacity = '1';
        questionItem.style.transform = 'translateY(0)';
    }, 50 * index);
    
    return questionItem;
}

function loadSubjectsAndTopics() {
    const userId = localStorage.getItem('userId');
    const subjectFilter = document.getElementById('subjectFilter');
    const topicFilter = document.getElementById('topicFilter');
    
    // Fetch subjects from the server
    fetch(`api/questions.php?action=getSubjects&userId=${userId}`)
        .then(response => response.json())
        .then(data => {
            if (data.success && data.subjects.length > 0) {
                // Add each subject to the filter
                data.subjects.forEach(subject => {
                    const option = document.createElement('option');
                    option.value = subject;
                    option.textContent = subject;
                    subjectFilter.appendChild(option);
                });
            }
        })
        .catch(error => {
            console.error('Error:', error);
        });
    
    // Fetch topics from the server
    fetch(`api/questions.php?action=getTopics&userId=${userId}`)
        .then(response => response.json())
        .then(data => {
            if (data.success && data.topics.length > 0) {
                // Add each topic to the filter
                data.topics.forEach(topic => {
                    const option = document.createElement('option');
                    option.value = topic;
                    option.textContent = topic;
                    topicFilter.appendChild(option);
                });
            }
        })
        .catch(error => {
            console.error('Error:', error);
        });
}

function changePage(page) {
    loadQuestions(page);
    
    // Scroll to top of questions container
    const questionsContainer = document.querySelector('.questions-container');
    if (questionsContainer) {
        questionsContainer.scrollIntoView({ behavior: 'smooth' });
    }
}

function openQuestionModal(questionId = null) {
    const modal = document.getElementById('questionModal');
    const modalTitle = document.getElementById('modalTitle');
    const questionForm = document.getElementById('questionForm');
    
    // Reset the form
    questionForm.reset();
    document.getElementById('questionId').value = '';
    
    if (questionId) {
        // Edit mode
        modalTitle.textContent = 'Edit Question';
        loadQuestionDetails(questionId);
    } else {
        // Add mode
        modalTitle.textContent = 'Add New Question';
    }
    
    // Show the modal with animation
    modal.style.display = 'block';
    setTimeout(() => {
        modal.querySelector('.modal-content').style.transform = 'translateY(0)';
        modal.querySelector('.modal-content').style.opacity = '1';
    }, 10);
    
    // Toggle MCQ options based on initial question type
    toggleMcqOptions();
}

function closeModal(modal) {
    if (!modal) return;
    
    // Animate modal closing
    modal.querySelector('.modal-content').style.transform = 'translateY(-50px)';
    modal.querySelector('.modal-content').style.opacity = '0';
    
    setTimeout(() => {
        modal.style.display = 'none';
    }, 300);
}

function toggleMcqOptions() {
    const questionType = document.getElementById('questionType').value;
    const mcqOptions = document.getElementById('mcqOptions');
    
    if (questionType === 'mcq') {
        mcqOptions.style.display = 'block';
        const optionInputs = mcqOptions.querySelectorAll('input[type="text"]');
        const radioInputs = mcqOptions.querySelectorAll('input[type="radio"]');
        
        optionInputs.forEach(input => input.required = true);
        radioInputs[0].required = true;
    } else {
        mcqOptions.style.display = 'none';
        const optionInputs = mcqOptions.querySelectorAll('input[type="text"]');
        const radioInputs = mcqOptions.querySelectorAll('input[type="radio"]');
        
        optionInputs.forEach(input => input.required = false);
        radioInputs[0].required = false;
    }
}

function addMcqOption() {
    const optionsContainer = document.querySelector('.mcq-options-container');
    const optionCount = optionsContainer.querySelectorAll('.option-group').length;
    
    const optionGroup = document.createElement('div');
    optionGroup.className = 'option-group';
    
    optionGroup.innerHTML = `
        <div class="option-input">
            <input type="text" name="option[]" placeholder="Option ${optionCount + 1}" required>
        </div>
        <div class="option-radio">
            <input type="radio" name="correctOption" value="${optionCount}">
            <label>Correct</label>
        </div>
        <button type="button" class="btn danger btn-sm remove-option">
            <i class="fas fa-times"></i>
        </button>
    `;
    
    optionsContainer.appendChild(optionGroup);
    
    // Add event listener to remove button
    optionGroup.querySelector('.remove-option').addEventListener('click', () => {
        optionGroup.remove();
        
        // Update option numbers
        const options = optionsContainer.querySelectorAll('.option-group');
        options.forEach((option, index) => {
            option.querySelector('input[type="text"]').placeholder = `Option ${index + 1}`;
            option.querySelector('input[type="radio"]').value = index;
        });
    });
}

function loadQuestionDetails(questionId) {
    const userId = localStorage.getItem('userId');
    
    // Fetch question details from the server
    fetch(`api/questions.php?action=getQuestionDetails&userId=${userId}&questionId=${questionId}`)
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                const question = data.question;
                
                // Fill the form with question details
                document.getElementById('questionId').value = question.id;
                document.getElementById('subject').value = question.subject;
                document.getElementById('topic').value = question.topic;
                document.getElementById('questionText').value = question.question;
                document.getElementById('marks').value = question.marks;
                document.getElementById('difficulty').value = question.difficulty;
                document.getElementById('questionType').value = question.type;
                
                // Fill answer if available
                if (question.answer) {
                    document.getElementById('answerText').value = question.answer;
                }
                
                // Fill tags if available
                if (question.tags) {
                    document.getElementById('tags').value = question.tags;
                }
                
                // Handle MCQ options
                if (question.type === 'mcq' && question.options) {
                    // Clear existing options
                    const optionsContainer = document.querySelector('.mcq-options-container');
                    optionsContainer.innerHTML = '';
                    
                    // Add each option
                    question.options.forEach((option, index) => {
                        const optionGroup = document.createElement('div');
                        optionGroup.className = 'option-group';
                        
                        optionGroup.innerHTML = `
                            <div class="option-input">
                                <input type="text" name="option[]" placeholder="Option ${index + 1}" value="${option}" required>
                            </div>
                            <div class="option-radio">
                                <input type="radio" name="correctOption" value="${index}" ${index === Number.parseInt(question.correctOption) ? 'checked' : ''}>
                                <label>Correct</label>
                            </div>
                            ${index > 3 ? `
                            <button type="button" class="btn danger btn-sm remove-option">
                                <i class="fas fa-times"></i>
                            </button>
                            ` : ''}
                        `;
                        
                        optionsContainer.appendChild(optionGroup);
                        
                        // Add event listener to remove button if present
                        const removeBtn = optionGroup.querySelector('.remove-option');
                        if (removeBtn) {
                            removeBtn.addEventListener('click', () => {
                                optionGroup.remove();
                                
                                // Update option numbers
                                const options = optionsContainer.querySelectorAll('.option-group');
                                options.forEach((option, index) => {
                                    option.querySelector('input[type="text"]').placeholder = `Option ${index + 1}`;
                                    option.querySelector('input[type="radio"]').value = index;
                                });
                            });
                        }
                    });
                }
                
                // Toggle MCQ options based on question type
                toggleMcqOptions();
            } else {
                console.error('Error loading question details:', data.message);
                alert('Error loading question details: ' + data.message);
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('An error occurred. Please try again.');
        });
}

function saveQuestion() {
    const userId = localStorage.getItem('userId');
    const questionId = document.getElementById('questionId').value;
    const subject = document.getElementById('subject').value;
    const topic = document.getElementById('topic').value;
    const questionText = document.getElementById('questionText').value;
    const marks = document.getElementById('marks').value;
    const difficulty = document.getElementById('difficulty').value;
    const questionType = document.getElementById('questionType').value;
    const answerText = document.getElementById('answerText').value;
    const tags = document.getElementById('tags').value;
    
    // Show loading state
    const submitBtn = document.querySelector('#questionForm button[type="submit"]');
    const originalBtnText = submitBtn.innerHTML;
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
    submitBtn.disabled = true;
    
    // Prepare question data
    const questionData = {
        action: questionId ? 'updateQuestion' : 'addQuestion',
        userId: userId,
        subject: subject,
        topic: topic,
        question: questionText,
        marks: marks,
        difficulty: difficulty,
        type: questionType,
        answer: answerText,
        tags: tags
    };
    
    // Add question ID if editing
    if (questionId) {
        questionData.questionId = questionId;
    }
    
    // Add MCQ options if applicable
    if (questionType === 'mcq') {
        const optionInputs = document.querySelectorAll('#mcqOptions input[type="text"]');
        const radioInputs = document.querySelectorAll('#mcqOptions input[type="radio"]');
        
        const options = [];
        optionInputs.forEach(input => {
            options.push(input.value);
        });
        
        let correctOption = null;
        radioInputs.forEach((radio, index) => {
            if (radio.checked) {
                correctOption = index;
            }
        });
        
        questionData.options = options;
        questionData.correctOption = correctOption;
    }
    
    // Send question data to the server
    fetch('api/questions.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(questionData)
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Close the modal
            const modal = document.getElementById('questionModal');
            closeModal(modal);
            
            // Show success notification
            showNotification(questionId ? 'Question updated successfully!' : 'Question added successfully!', 'success');
            
            // Reload questions
            loadQuestions();
        } else {
            // Reset button state
            submitBtn.innerHTML = originalBtnText;
            submitBtn.disabled = false;
            
            console.error('Error saving question:', data.message);
            alert('Error saving question: ' + data.message);
        }
    })
    .catch(error => {
        // Reset button state
        submitBtn.innerHTML = originalBtnText;
        submitBtn.disabled = false;
        
        console.error('Error:', error);
        alert('An error occurred. Please try again.');
    });
}

function editQuestion(questionId) {
    openQuestionModal(questionId);
}

function duplicateQuestion(questionId) {
    const userId = localStorage.getItem('userId');
    
    // Send duplicate request to the server
    fetch('api/questions.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            action: 'duplicateQuestion',
            userId: userId,
            questionId: questionId
        })
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Show success notification
            showNotification('Question duplicated successfully!', 'success');
            
            // Reload questions
            loadQuestions();
        } else {
            console.error('Error duplicating question:', data.message);
            alert('Error duplicating question: ' + data.message);
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('An error occurred. Please try again.');
    });
}

function deleteQuestion(questionId) {
    if (confirm('Are you sure you want to delete this question? This action cannot be undone.')) {
        const userId = localStorage.getItem('userId');
        
        // Send delete request to the server
        fetch('api/questions.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                action: 'deleteQuestion',
                userId: userId,
                questionId: questionId
            })
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Show success notification
                showNotification('Question deleted successfully!', 'success');
                
                // Reload questions
                loadQuestions();
            } else {
                console.error('Error deleting question:', data.message);
                alert('Error deleting question: ' + data.message);
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('An error occurred. Please try again.');
        });
    }
}

function openImportModal() {
    const modal = document.getElementById('importModal');
    
    // Show the modal with animation
    modal.style.display = 'block';
    setTimeout(() => {
        modal.querySelector('.modal-content').style.transform = 'translateY(0)';
        modal.querySelector('.modal-content').style.opacity = '1';
    }, 10);
}

function importQuestionsFromFile() {
    const userId = localStorage.getItem('userId');
    const fileInput = document.getElementById('importFile');
    const importSubject = document.getElementById('importSubject').value;
    
    if (!fileInput.files.length) {
        alert('Please select a file to import.');
        return;
    }
    
    const file = fileInput.files[0];
    const formData = new FormData();
    formData.append('file', file);
    formData.append('userId', userId);
    formData.append('subject', importSubject);
    formData.append('action', 'importQuestionsFromFile');
    
    // Show loading state
    const submitBtn = document.querySelector('#fileImportForm button[type="submit"]');
    const originalBtnText = submitBtn.innerHTML;
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Importing...';
    submitBtn.disabled = true;
    
    // Send import request to the server
    fetch('api/questions.php', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        // Reset button state
        submitBtn.innerHTML = originalBtnText;
        submitBtn.disabled = false;
        
        if (data.success) {
            // Close the modal
            const modal = document.getElementById('importModal');
            closeModal(modal);
            
            // Show success notification
            showNotification(`${data.count} questions imported successfully!`, 'success');
            
            // Reload questions
            loadQuestions();
        } else {
            console.error('Error importing questions:', data.message);
            alert('Error importing questions: ' + data.message);
        }
    })
    .catch(error => {
        // Reset button state
        submitBtn.innerHTML = originalBtnText;
        submitBtn.disabled = false;
        
        console.error('Error:', error);
        alert('An error occurred. Please try again.');
    });
}

function importQuestionsFromText() {
    const userId = localStorage.getItem('userId');
    const bulkText = document.getElementById('bulkTextArea').value;
    
    if (!bulkText.trim()) {
        alert('Please enter some questions to import.');
        return;
    }
    
    // Show loading state
    const submitBtn = document.querySelector('#bulkTextForm button[type="submit"]');
    const originalBtnText = submitBtn.innerHTML;
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Importing...';
    submitBtn.disabled = true;
    
    // Send import request to the server
    fetch('api/questions.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            action: 'importQuestionsFromText',
            userId: userId,
            bulkText: bulkText
        })
    })
    .then(response => response.json())
    .then(data => {
        // Reset button state
        submitBtn.innerHTML = originalBtnText;
        submitBtn.disabled = false;
        
        if (data.success) {
            // Close the modal
            const modal = document.getElementById('importModal');
            closeModal(modal);
            
            // Show success notification
            showNotification(`${data.count} questions imported successfully!`, 'success');
            
            // Reload questions
            loadQuestions();
        } else {
            console.error('Error importing questions:', data.message);
            alert('Error importing questions: ' + data.message);
        }
    })
    .catch(error => {
        // Reset button state
        submitBtn.innerHTML = originalBtnText;
        submitBtn.disabled = false;
        
        console.error('Error:', error);
        alert('An error occurred. Please try again.');
    });
}

function exportQuestions() {
    const userId = localStorage.getItem('userId');
    const subjectFilter = document.getElementById('subjectFilter').value;
    const topicFilter = document.getElementById('topicFilter').value;
    const difficultyFilter = document.getElementById('difficultyFilter').value;
    const typeFilter = document.getElementById('typeFilter').value;
    const searchQuery = document.getElementById('searchQuestion').value;
    
    // Create export URL with filters
    const exportUrl = `api/questions.php?action=exportQuestions&userId=${userId}&subject=${subjectFilter}&topic=${topicFilter}&difficulty=${difficultyFilter}&type=${typeFilter}&search=${searchQuery}`;
    
    // Open export URL in a new tab
    window.open(exportUrl, '_blank');
}

function showNotification(message, type = 'info') {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.innerHTML = `
        <div class="notification-content">
            <i class="fas ${type === 'success' ? 'fa-check-circle' : type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle'}"></i>
            <span>${message}</span>
        </div>
        <button class="close-notification">
            <i class="fas fa-times"></i>
        </button>
    `;
    
    // Add to the DOM
    document.body.appendChild(notification);
    
    // Show notification with animation
    setTimeout(() => {
        notification.style.transform = 'translateX(0)';
        notification.style.opacity = '1';
    }, 10);
    
    // Add close button event listener
    notification.querySelector('.close-notification').addEventListener('click', () => {
        closeNotification(notification);
    });
    
    // Auto close after 5 seconds
    setTimeout(() => {
        closeNotification(notification);
    }, 5000);
}

function closeNotification(notification) {
    if (notification) {
        notification.style.transform = "translateX(100%)";
        notification.style.opacity = "0";
        setTimeout(() => {
            notification.remove();
        }, 300);
    }
}

document.addEventListener("DOMContentLoaded", function () {
    // Get the buttons
    const importBtn = document.getElementById("importQuestionsBtn");
    const exportBtn = document.getElementById("exportQuestionsBtn");
    const addQuestionBtn = document.getElementById("addQuestionBtn");

    // Get the modals
    const importModal = document.getElementById("importModal");
    const questionModal = document.getElementById("questionModal");

    // Function to open a modal
    function openModal(modal) {
        if (modal) {
            modal.style.display = "block";
        }
    }

    // Function to close a modal
    function closeModal(modal) {
        if (modal) {
            modal.style.display = "none";
        }
    }

    // Add event listeners to buttons
    if (importBtn) {
        importBtn.addEventListener("click", function () {
            openModal(importModal);
        });
    }

    if (addQuestionBtn) {
        addQuestionBtn.addEventListener("click", function () {
            openModal(questionModal);
        });
    }

    // Close modals when clicking the close button
    document.querySelectorAll(".close").forEach(closeBtn => {
        closeBtn.addEventListener("click", function () {
            closeModal(this.closest(".modal"));
        });
    });

    // Close modal when clicking outside of it
    window.addEventListener("click", function (event) {
        document.querySelectorAll(".modal").forEach(modal => {
            if (event.target === modal) {
                closeModal(modal);
            }
        });
    });
});


document.addEventListener("DOMContentLoaded", function () {
    // Subjects and their related topics
    const subjects = {
        "Mathematics": ["Algebra", "Geometry", "Calculus", "Trigonometry"],
        "Physics": ["Mechanics", "Optics", "Thermodynamics", "Electromagnetism"],
        "Chemistry": ["Organic", "Inorganic", "Physical", "Analytical"],
        "Biology": ["Genetics", "Ecology", "Anatomy", "Microbiology"],
        "English": ["Grammar", "Literature", "Writing Skills"],
        "History": ["Ancient", "Medieval", "Modern"],
        "Geography": ["Physical", "Human", "Environmental"]
    };
    const subjectDropdown = document.getElementById("subject");
    const topicDropdown = document.getElementById("topic");
    // Populate subjects
    Object.keys(subjects).forEach(subject => {
        let option = document.createElement("option");
        option.value = subject;
        option.textContent = subject;
        subjectDropdown.appendChild(option);
    });
    // Update topics when subject changes
    subjectDropdown.addEventListener("change", function () {
        const selectedSubject = subjectDropdown.value;
        topicDropdown.innerHTML = '<option value="">Select Topic</option>'; // Reset topics
        if (selectedSubject) {
            subjects[selectedSubject].forEach(topic => {
                let option = document.createElement("option");
                option.value = topic;
                option.textContent = topic;
                topicDropdown.appendChild(option);
            });
        }
    });
});
                     


