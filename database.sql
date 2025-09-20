

USE question_paper_db;

CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subject VARCHAR(255) NOT NULL,
    question TEXT NOT NULL,
    type ENUM('MCQ', 'Short Answer', 'Long Answer') NOT NULL,
    difficulty ENUM('Easy', 'Medium', 'Hard') NOT NULL,
    marks INT NOT NULL
);

INSERT INTO questions (subject, question, type, difficulty, marks) VALUES
-- Mathematics (Easy)
('Mathematics', 'What is 5 + 3?', 'MCQ', 'Easy', 2),
('Mathematics', 'Find the value of 7 × 6.', 'MCQ', 'Easy', 2),
('Mathematics', 'Solve: 12 ÷ 4 = ?', 'MCQ', 'Easy', 2),
('Mathematics', 'What is the square of 9?', 'MCQ', 'Easy', 3),
('Mathematics', 'Identify the even numbers from 1 to 10.', 'Short Answer', 'Easy', 4),

-- Mathematics (Medium)
('Mathematics', 'Solve: 3x - 7 = 11.', 'Short Answer', 'Medium', 5),
('Mathematics', 'Find the area of a rectangle with length 12 cm and width 5 cm.', 'Short Answer', 'Medium', 6),
('Mathematics', 'If a triangle has angles 45° and 90°, find the third angle.', 'MCQ', 'Medium', 4),
('Mathematics', 'Convert 0.75 into a fraction.', 'MCQ', 'Medium', 3),
('Mathematics', 'Find the LCM of 12 and 18.', 'Short Answer', 'Medium', 5),

-- Mathematics (Hard)
('Mathematics', 'Prove that the sum of the interior angles of a pentagon is 540°.', 'Long Answer', 'Hard', 10),
('Mathematics', 'Solve: x² - 4x - 21 = 0.', 'Long Answer', 'Hard', 8),
('Mathematics', 'Calculate the derivative of f(x) = 3x³ - 5x² + 7.', 'Long Answer', 'Hard', 10),
('Mathematics', 'If the probability of winning a game is 0.3, what is the probability of losing?', 'MCQ', 'Hard', 6),
('Mathematics', 'Find the integral of ∫ (2x + 3) dx.', 'Long Answer', 'Hard', 10),

-- Science (Easy)
('Science', 'What is the chemical symbol for water?', 'MCQ', 'Easy', 2),
('Science', 'What is the main gas found in the air we breathe?', 'MCQ', 'Easy', 2),
('Science', 'Name the planet closest to the Sun.', 'MCQ', 'Easy', 3),
('Science', 'Which organ pumps blood throughout the human body?', 'MCQ', 'Easy', 3),
('Science', 'What do plants need for photosynthesis?', 'Short Answer', 'Easy', 4),

-- Science (Medium)
('Science', 'Explain Newton’s first law of motion.', 'Short Answer', 'Medium', 5),
('Science', 'Describe the process of evaporation.', 'Short Answer', 'Medium', 6),
('Science', 'What is the pH level of pure water?', 'MCQ', 'Medium', 4),
('Science', 'Define potential energy and give an example.', 'Short Answer', 'Medium', 5),
('Science', 'How does the ozone layer protect the Earth?', 'Short Answer', 'Medium', 6),

-- Science (Hard)
('Science', 'Describe the process of mitosis in five steps.', 'Long Answer', 'Hard', 10),
('Science', 'What are the three laws of thermodynamics?', 'Long Answer', 'Hard', 8),
('Science', 'Write a short essay on how renewable energy benefits the environment.', 'Long Answer', 'Hard', 10),
('Science', 'Explain the principle behind an electric generator.', 'Short Answer', 'Hard', 6),
('Science', 'Discuss the structure and function of DNA.', 'Long Answer', 'Hard', 10),

-- Computer Science (Easy)
('Computer Science', 'What does HTML stand for?', 'MCQ', 'Easy', 2),
('Computer Science', 'What is the full form of CPU?', 'MCQ', 'Easy', 2),
('Computer Science', 'Name one programming language.', 'MCQ', 'Easy', 2),
('Computer Science', 'Which part of a computer is used for storage?', 'MCQ', 'Easy', 3),
('Computer Science', 'Define an algorithm.', 'Short Answer', 'Easy', 4),

-- Computer Science (Medium)
('Computer Science', 'What is the difference between RAM and ROM?', 'Short Answer', 'Medium', 6),
('Computer Science', 'Explain the purpose of an operating system.', 'Short Answer', 'Medium', 6),
('Computer Science', 'What is the role of a compiler?', 'MCQ', 'Medium', 4),
('Computer Science', 'How does the internet work?', 'Short Answer', 'Medium', 6),
('Computer Science', 'What is object-oriented programming (OOP)?', 'Short Answer', 'Medium', 6),

-- Computer Science (Hard)
('Computer Science', 'Explain the concept of recursion with an example.', 'Long Answer', 'Hard', 10),
('Computer Science', 'What are the four pillars of OOP?', 'Long Answer', 'Hard', 8),
('Computer Science', 'Write a program to find the factorial of a number using PHP.', 'Long Answer', 'Hard', 10),
('Computer Science', 'Explain the differences between TCP and UDP.', 'Short Answer', 'Hard', 6),
('Computer Science', 'What is database normalization? Explain with examples.', 'Long Answer', 'Hard', 10),

-- Engineering Chemistry (Easy)
('Engineering Chemistry', 'What is the chemical formula of methane?', 'MCQ', 'Easy', 2),
('Engineering Chemistry', 'Define pH scale.', 'Short Answer', 'Easy', 3),
('Engineering Chemistry', 'Name one application of nanotechnology.', 'Short Answer', 'Easy', 4),
('Engineering Chemistry', 'What is the atomic number of oxygen?', 'MCQ', 'Easy', 2),
('Engineering Chemistry', 'State one use of polymers.', 'Short Answer', 'Easy', 4),

-- Engineering Chemistry (Medium)
('Engineering Chemistry', 'What is the difference between organic and inorganic chemistry?', 'Short Answer', 'Medium', 5),
('Engineering Chemistry', 'Explain the process of electrolysis.', 'Short Answer', 'Medium', 6),
('Engineering Chemistry', 'What is the role of a catalyst in a chemical reaction?', 'MCQ', 'Medium', 4),
('Engineering Chemistry', 'How does pH affect chemical reactions?', 'Short Answer', 'Medium', 5),
('Engineering Chemistry', 'Describe the properties of acids and bases.', 'Short Answer', 'Medium', 6),

-- Engineering Chemistry (Hard)
('Engineering Chemistry', 'Explain the concept of chemical equilibrium.', 'Long Answer', 'Hard', 10),
('Engineering Chemistry', 'Describe the process of polymerization.', 'Long Answer', 'Hard', 8),
('Engineering Chemistry', 'What are the different types of spectroscopy?', 'Long Answer', 'Hard', 10),
('Engineering Chemistry', 'Discuss the thermodynamics of chemical reactions.', 'Short Answer', 'Hard', 6),
('Engineering Chemistry', 'Explain the concept of quantum chemistry.', 'Long Answer', 'Hard', 10),

-- Problem Solving and Python Programming (Easy)
('Problem Solving and Python Programming', 'What is a variable in Python?', 'MCQ', 'Easy', 2),
('Problem Solving and Python Programming', 'Define a function in Python.', 'Short Answer', 'Easy', 3),
('Problem Solving and Python Programming', 'What is the purpose of indentation in Python?', 'MCQ', 'Easy', 2),
('Problem Solving and Python Programming', 'Write a simple Python program to print "Hello, World!".', 'Short Answer', 'Easy', 4),
('Problem Solving and Python Programming', 'What are the different data types in Python?', 'Short Answer', 'Easy', 4),

-- Problem Solving and Python Programming (Medium)
('Problem Solving and Python Programming', 'What is the difference between a list and a tuple in Python?', 'Short Answer', 'Medium', 5),
('Problem Solving and Python Programming', 'Write a Python program to find the factorial of a number using iteration.', 'Long Answer', 'Medium', 7),
('Problem Solving and Python Programming', 'How does the "break" statement work in Python loops?', 'MCQ', 'Medium', 3),
('Problem Solving and Python Programming', 'Explain the difference between "is" and "==" operators in Python.', 'Short Answer', 'Medium', 5),
('Problem Solving and Python Programming', 'Write a Python program to check if a number is prime.', 'Long Answer', 'Medium', 7),

-- Problem Solving and Python Programming (Hard)
('Problem Solving and Python Programming', 'Write a Python program to implement bubble sort.', 'Long Answer', 'Hard', 10),
('Problem Solving and Python Programming', 'Explain how recursion works in Python with an example.', 'Long Answer', 'Hard', 8),
('Problem Solving and Python Programming', 'Describe how to handle exceptions in Python.', 'Long Answer', 'Hard', 10),
('Problem Solving and Python Programming', 'What are lambda functions? Provide an example.', 'Short Answer', 'Hard', 6),
('Problem Solving and Python Programming', 'Explain the difference between deep copy and shallow copy.', 'Long Answer', 'Hard', 10),

-- Professional English I (Easy)
('Professional English I', 'What is a noun? Give an example.', 'MCQ', 'Easy', 2),
('Professional English I', 'Define a sentence with an example.', 'Short Answer', 'Easy', 3),
('Professional English I', 'What is the meaning of the word "communication"?', 'MCQ', 'Easy', 2),
('Professional English I', 'Write a simple greeting used in professional emails.', 'Short Answer', 'Easy', 3),
('Professional English I', 'What are the basic punctuation marks in English?', 'Short Answer', 'Easy', 4),


-- Professional English I (Medium)
('Professional English I', 'What is an idiom? Give an example.', 'Short Answer', 'Medium', 5),
('Professional English I', 'Define active and passive voice with examples.', 'Short Answer', 'Medium', 6),
('Professional English I', 'What is the structure of a formal letter?', 'Short Answer', 'Medium', 5),
('Professional English I', 'Write a short essay on "The Importance of Communication Skills".', 'Long Answer', 'Medium', 8),
('Professional English I', 'How do you write a professional email?', 'Short Answer', 'Medium', 6),

-- Professional English I (Hard)
('Professional English I', 'Write a report on a given topic.', 'Long Answer', 'Hard', 10),
('Professional English I', 'Explain the role of tone in professional communication.', 'Long Answer', 'Hard', 8),
('Professional English I', 'Describe the process of conducting a formal debate.', 'Long Answer', 'Hard', 10),
('Professional English I', 'What are the key elements of an effective presentation?', 'Short Answer', 'Hard', 6),
('Professional English I', 'Write a research paper abstract on a given topic.', 'Long Answer', 'Hard', 10),

-- Matrices and Calculus (Easy)
('Matrices and Calculus', 'What is a matrix?', 'MCQ', 'Easy', 2),
('Matrices and Calculus', 'Define differentiation.', 'Short Answer', 'Easy', 3),
('Matrices and Calculus', 'Find the derivative of f(x) = x^2.', 'MCQ', 'Easy', 2),
('Matrices and Calculus', 'What is the determinant of a 2x2 matrix?', 'Short Answer', 'Easy', 4),
('Matrices and Calculus', 'What is the integral of ∫ x dx?', 'Short Answer', 'Easy', 4),

-- Matrices and Calculus (Medium)
('Matrices and Calculus', 'Solve: ∫ (x^2 + 2x) dx.', 'Short Answer', 'Medium', 5),
('Matrices and Calculus', 'Find the inverse of a given matrix.', 'Short Answer', 'Medium', 6),
('Matrices and Calculus', 'What is the Laplace transform?', 'Short Answer', 'Medium', 6),
('Matrices and Calculus', 'Define a partial derivative and give an example.', 'Short Answer', 'Medium', 5),
('Matrices and Calculus', 'Find the eigenvalues of a given 2x2 matrix.', 'Short Answer', 'Medium', 6),

-- Matrices and Calculus (Hard)
('Matrices and Calculus', 'Solve: ∫ (x^3 - 4x + 6) dx.', 'Long Answer', 'Hard', 10),
('Matrices and Calculus', 'Explain the concept of vector spaces.', 'Long Answer', 'Hard', 8),
('Matrices and Calculus', 'Find the Taylor series expansion of e^x.', 'Long Answer', 'Hard', 10),
('Matrices and Calculus', 'Discuss the application of matrices in real-life problems.', 'Short Answer', 'Hard', 6),
('Matrices and Calculus', 'Prove that the determinant of an orthogonal matrix is ±1.', 'Long Answer', 'Hard', 10),

-- Engineering Physics (Easy)
('Engineering Physics', 'What is Newton’s second law of motion?', 'MCQ', 'Easy', 2),
('Engineering Physics', 'What is the SI unit of force?', 'MCQ', 'Easy', 2),
('Engineering Physics', 'Define work in physics.', 'Short Answer', 'Easy', 3),
('Engineering Physics', 'State Hooke’s law.', 'Short Answer', 'Easy', 4),
('Engineering Physics', 'What is the speed of light in vacuum?', 'MCQ', 'Easy', 2),

-- Engineering Physics (Medium)
('Engineering Physics', 'Derive the equation of motion: v = u + at.', 'Short Answer', 'Medium', 5),
('Engineering Physics', 'What is the difference between scalar and vector quantities?', 'Short Answer', 'Medium', 5),
('Engineering Physics', 'Explain the concept of resonance.', 'Short Answer', 'Medium', 6),
('Engineering Physics', 'Describe the laws of thermodynamics.', 'Long Answer', 'Medium', 8),
('Engineering Physics', 'What is the Doppler effect?', 'MCQ', 'Medium', 4),

-- Engineering Physics (Hard)
('Engineering Physics', 'Derive the Schrödinger wave equation.', 'Long Answer', 'Hard', 10),
('Engineering Physics', 'Explain the concept of quantum entanglement.', 'Long Answer', 'Hard', 8),
('Engineering Physics', 'What is the significance of Maxwell’s equations?', 'Long Answer', 'Hard', 10),
('Engineering Physics', 'Describe the working principle of a laser.', 'Short Answer', 'Hard', 6),
('Engineering Physics', 'Explain the theory of relativity and its implications.', 'Long Answer', 'Hard', 10),

-- Basic Electrical and Electronics Engineering (Easy)
('Basic Electrical and Electronics Engineering', 'What is Ohm’s law?', 'MCQ', 'Easy', 2),
('Basic Electrical and Electronics Engineering', 'What is the function of a diode?', 'MCQ', 'Easy', 2),
('Basic Electrical and Electronics Engineering', 'Define resistance.', 'Short Answer', 'Easy', 3),
('Basic Electrical and Electronics Engineering', 'What is AC and DC current?', 'Short Answer', 'Easy', 4),
('Basic Electrical and Electronics Engineering', 'Name one semiconductor material.', 'MCQ', 'Easy', 2),

-- Basic Electrical and Electronics Engineering (Medium)
('Basic Electrical and Electronics Engineering', 'Explain the working principle of a transformer.', 'Short Answer', 'Medium', 5),
('Basic Electrical and Electronics Engineering', 'What is the difference between a series and parallel circuit?', 'Short Answer', 'Medium', 5),
('Basic Electrical and Electronics Engineering', 'Describe the characteristics of a PN junction diode.', 'Short Answer', 'Medium', 6),
('Basic Electrical and Electronics Engineering', 'What are the advantages of three-phase power over single-phase power?', 'Long Answer', 'Medium', 8),
('Basic Electrical and Electronics Engineering', 'Explain the working of a transistor in common emitter configuration.', 'Short Answer', 'Medium', 6),

-- Basic Electrical and Electronics Engineering (Hard)
('Basic Electrical and Electronics Engineering', 'Explain the concept of electromagnetic induction and derive Faraday’s law.', 'Long Answer', 'Hard', 10),
('Basic Electrical and Electronics Engineering', 'Describe the working of a full-wave rectifier with a circuit diagram.', 'Long Answer', 'Hard', 8),
('Basic Electrical and Electronics Engineering', 'What are synchronous and asynchronous machines? Compare them.', 'Long Answer', 'Hard', 10),
('Basic Electrical and Electronics Engineering', 'Explain the working of an operational amplifier as an integrator.', 'Short Answer', 'Hard', 6),
('Basic Electrical and Electronics Engineering', 'What are the different types of power losses in a transformer? How can they be minimized?', 'Long Answer', 'Hard', 10),

-- Programming in C (Easy)
('Programming in C', 'What does printf() function do in C?', 'MCQ', 'Easy', 2),
('Programming in C', 'What is a variable in C?', 'Short Answer', 'Easy', 3),
('Programming in C', 'Write the syntax for a for loop in C.', 'Short Answer', 'Easy', 4),
('Programming in C', 'What is the difference between = and == in C?', 'Short Answer', 'Easy', 4),
('Programming in C', 'What is an array in C?', 'Short Answer', 'Easy', 4),

-- Programming in C (Medium)
('Programming in C', 'Explain the difference between call by value and call by reference in C.', 'Short Answer', 'Medium', 5),
('Programming in C', 'Write a C program to find the factorial of a number using recursion.', 'Long Answer', 'Medium', 7),
('Programming in C', 'What is a pointer? Explain with an example.', 'Short Answer', 'Medium', 6),
('Programming in C', 'Differentiate between structure and union in C.', 'Short Answer', 'Medium', 6),
('Programming in C', 'Write a C program to check whether a given number is prime or not.', 'Long Answer', 'Medium', 7),

-- Programming in C (Hard)
('Programming in C', 'Explain memory allocation functions malloc(), calloc(), realloc(), and free() in C.', 'Long Answer', 'Hard', 10),
('Programming in C', 'Write a C program to implement a simple linked list.', 'Long Answer', 'Hard', 10),
('Programming in C', 'What are file handling functions in C? Explain with an example.', 'Long Answer', 'Hard', 8),
('Programming in C', 'Explain the working of function pointers in C with an example.', 'Short Answer', 'Hard', 6),
('Programming in C', 'Describe how dynamic memory allocation works in C.', 'Long Answer', 'Hard', 10),

-- Engineering Graphics (Easy)
('Engineering Graphics', 'What is an orthographic projection?', 'Short Answer', 'Easy', 4),
('Engineering Graphics', 'Define isometric projection.', 'Short Answer', 'Easy', 4),
('Engineering Graphics', 'What are the basic types of lines used in technical drawings?', 'Short Answer', 'Easy', 4),
('Engineering Graphics', 'What is the importance of dimensioning in drawings?', 'Short Answer', 'Easy', 4),
('Engineering Graphics', 'What is first-angle projection?', 'MCQ', 'Easy', 2),

-- Engineering Graphics (Medium)
('Engineering Graphics', 'Differentiate between first-angle and third-angle projection.', 'Short Answer', 'Medium', 5),
('Engineering Graphics', 'Explain the steps involved in drawing an isometric view of an object.', 'Short Answer', 'Medium', 6),
('Engineering Graphics', 'What are the different types of sections used in technical drawings?', 'Short Answer', 'Medium', 6),
('Engineering Graphics', 'Describe the principles of perspective projection.', 'Long Answer', 'Medium', 8),
('Engineering Graphics', 'Explain the importance of tolerances and fits in engineering drawings.', 'Short Answer', 'Medium', 6),

-- Engineering Graphics (Hard)
('Engineering Graphics', 'Explain the development of surfaces and its applications in engineering.', 'Long Answer', 'Hard', 10),
('Engineering Graphics', 'Describe the steps to construct an intersection of solids with an example.', 'Long Answer', 'Hard', 10),
('Engineering Graphics', 'How do auxiliary views help in engineering drawings? Explain with an example.', 'Long Answer', 'Hard', 8),
('Engineering Graphics', 'What is the importance of GD&T (Geometric Dimensioning and Tolerancing) in modern engineering?', 'Short Answer', 'Hard', 6),
('Engineering Graphics', 'Explain the concept of true length and true shape in projection of solids.', 'Long Answer', 'Hard', 10),

-- Professional English II (Easy)
('Professional English II', 'What is a noun?', 'MCQ', 'Easy', 2),
('Professional English II', 'Define a verb with an example.', 'Short Answer', 'Easy', 3),
('Professional English II', 'What is the difference between active and passive voice?', 'Short Answer', 'Easy', 4),
('Professional English II', 'Write a sentence using a conjunction.', 'Short Answer', 'Easy', 3),
('Professional English II', 'Define a preposition with an example.', 'Short Answer', 'Easy', 3),

-- Professional English II (Medium)
('Professional English II', 'What are homophones? Give three examples.', 'Short Answer', 'Medium', 5),
('Professional English II', 'Explain the importance of tone in professional communication.', 'Short Answer', 'Medium', 6),
('Professional English II', 'Write a formal email requesting leave from your manager.', 'Long Answer', 'Medium', 8),
('Professional English II', 'What is the difference between formal and informal language? Provide examples.', 'Short Answer', 'Medium', 6),
('Professional English II', 'Write a short essay on "The Importance of Time Management in Professional Life".', 'Long Answer', 'Medium', 8),

-- Professional English II (Hard)
('Professional English II', 'Explain the key elements of a persuasive speech.', 'Long Answer', 'Hard', 10),
('Professional English II', 'Write a business report on a given topic.', 'Long Answer', 'Hard', 10),
('Professional English II', 'Describe the process of conducting an effective meeting.', 'Long Answer', 'Hard', 8),
('Professional English II', 'What are rhetorical devices? Provide examples and explain their impact in communication.', 'Short Answer', 'Hard', 6),
('Professional English II', 'Write a research-based article on "The Role of Emotional Intelligence in Workplace Communication".', 'Long Answer', 'Hard', 10),

-- Statistics and Numerical Methods (Easy)
('Statistics and Numerical Methods', 'What is mean in statistics?', 'Short Answer', 'Easy', 3),
('Statistics and Numerical Methods', 'Define standard deviation.', 'Short Answer', 'Easy', 4),
('Statistics and Numerical Methods', 'What is the mode of a dataset?', 'MCQ', 'Easy', 2),
('Statistics and Numerical Methods', 'Explain the concept of probability.', 'Short Answer', 'Easy', 4),
('Statistics and Numerical Methods', 'What is a histogram?', 'Short Answer', 'Easy', 3),

-- Statistics and Numerical Methods (Medium)
('Statistics and Numerical Methods', 'Differentiate between discrete and continuous data.', 'Short Answer', 'Medium', 5),
('Statistics and Numerical Methods', 'Explain the concept of correlation and its types.', 'Short Answer', 'Medium', 6),
('Statistics and Numerical Methods', 'Describe the steps to compute linear regression.', 'Long Answer', 'Medium', 8),
('Statistics and Numerical Methods', 'What is numerical integration? Explain with an example.', 'Short Answer', 'Medium', 6),
('Statistics and Numerical Methods', 'Solve a system of linear equations using Gauss elimination method.', 'Long Answer', 'Medium', 8),

-- Statistics and Numerical Methods (Hard)
('Statistics and Numerical Methods', 'Explain the Newton-Raphson method for finding roots of an equation.', 'Long Answer', 'Hard', 10),
('Statistics and Numerical Methods', 'Describe the Monte Carlo method and its applications in numerical analysis.', 'Long Answer', 'Hard', 10),
('Statistics and Numerical Methods', 'What is the significance of eigenvalues and eigenvectors in statistics?', 'Long Answer', 'Hard', 8),
('Statistics and Numerical Methods', 'Solve a numerical problem using Runge-Kutta method of fourth order.', 'Short Answer', 'Hard', 6),
('Statistics and Numerical Methods', 'Explain hypothesis testing and its significance in statistics.', 'Long Answer', 'Hard', 10),

-- Physics for Information Science (Easy)
('Physics for Information Science', 'What is the principle of a laser?', 'Short Answer', 'Easy', 4),
('Physics for Information Science', 'Define optical fiber.', 'Short Answer', 'Easy', 4),
('Physics for Information Science', 'What is the speed of light in glass?', 'MCQ', 'Easy', 2),
('Physics for Information Science', 'Describe the concept of quantum computing.', 'Short Answer', 'Easy', 5),
('Physics for Information Science', 'What is a photodiode used for?', 'MCQ', 'Easy', 2),

-- Physics for Information Science (Medium)
('Physics for Information Science', 'Explain the working principle of a semiconductor laser.', 'Short Answer', 'Medium', 6),
('Physics for Information Science', 'What are the different types of optical fibers? Explain their differences.', 'Short Answer', 'Medium', 6),
('Physics for Information Science', 'Describe the concept of superconductivity and its applications.', 'Long Answer', 'Medium', 8),
('Physics for Information Science', 'What is Heisenberg’s Uncertainty Principle? Explain with an example.', 'Short Answer', 'Medium', 6),
('Physics for Information Science', 'Discuss the applications of nanotechnology in information science.', 'Long Answer', 'Medium', 8),

-- Physics for Information Science (Hard)
('Physics for Information Science', 'Explain the concept of quantum entanglement and its role in quantum computing.', 'Long Answer', 'Hard', 10),
('Physics for Information Science', 'Derive the Schrodinger equation and explain its significance.', 'Long Answer', 'Hard', 10),
('Physics for Information Science', 'What are photonic crystals? Discuss their applications.', 'Long Answer', 'Hard', 8),
('Physics for Information Science', 'Describe the working of a quantum dot and its significance in nanophotonics.', 'Short Answer', 'Hard', 6),
('Physics for Information Science', 'Explain the concept of wave-particle duality and its impact on modern physics.', 'Long Answer', 'Hard', 10),

-- Data Structures (Easy)
('Data Structures', 'What is an array?', 'MCQ', 'Easy', 2),
('Data Structures', 'Define a linked list.', 'Short Answer', 'Easy', 3),
('Data Structures', 'What is the time complexity of binary search?', 'MCQ', 'Easy', 2),
('Data Structures', 'Explain the difference between stack and queue.', 'Short Answer', 'Easy', 4),
('Data Structures', 'What is a circular linked list?', 'Short Answer', 'Easy', 4),

-- Data Structures (Medium)
('Data Structures', 'What are the different types of linked lists? Explain with examples.', 'Short Answer', 'Medium', 6),
('Data Structures', 'Explain the concept of dynamic memory allocation in data structures.', 'Short Answer', 'Medium', 6),
('Data Structures', 'Write an algorithm to implement a stack using an array.', 'Long Answer', 'Medium', 8),
('Data Structures', 'What is a priority queue? Explain its applications.', 'Short Answer', 'Medium', 6),
('Data Structures', 'Describe the process of depth-first search (DFS) in a graph.', 'Long Answer', 'Medium', 8),

-- Data Structures (Hard)
('Data Structures', 'Explain the working of Dijkstra’s algorithm with an example.', 'Long Answer', 'Hard', 10),
('Data Structures', 'How does a red-black tree maintain balance? Explain with rotations.', 'Long Answer', 'Hard', 10),
('Data Structures', 'Describe the working of the Floyd-Warshall algorithm.', 'Long Answer', 'Hard', 8),
('Data Structures', 'Write an algorithm to implement a trie data structure and discuss its applications.', 'Short Answer', 'Hard', 6),
('Data Structures', 'Compare and contrast AVL trees and B-trees.', 'Long Answer', 'Hard', 10),

-- Digital Principles and Computer Organization (Easy)
('Digital Principles and Computer Organization', 'What is a logic gate?', 'MCQ', 'Easy', 2),
('Digital Principles and Computer Organization', 'Define a flip-flop.', 'Short Answer', 'Easy', 3),
('Digital Principles and Computer Organization', 'What is the difference between combinational and sequential circuits?', 'Short Answer', 'Easy', 4),
('Digital Principles and Computer Organization', 'What is a register?', 'MCQ', 'Easy', 2),
('Digital Principles and Computer Organization', 'Explain the function of ALU in a CPU.', 'Short Answer', 'Easy', 4),

-- Digital Principles and Computer Organization (Medium)
('Digital Principles and Computer Organization', 'Explain the working of a JK flip-flop with a truth table.', 'Short Answer', 'Medium', 6),
('Digital Principles and Computer Organization', 'What are multiplexers and demultiplexers? Explain their uses.', 'Short Answer', 'Medium', 6),
('Digital Principles and Computer Organization', 'Describe the different types of memory in a computer system.', 'Long Answer', 'Medium', 8),
('Digital Principles and Computer Organization', 'What is pipelining in computer architecture? Explain with an example.', 'Short Answer', 'Medium', 6),
('Digital Principles and Computer Organization', 'Compare and contrast RISC and CISC architectures.', 'Long Answer', 'Medium', 8),

-- Digital Principles and Computer Organization (Hard)
('Digital Principles and Computer Organization', 'Explain the working of Booth’s multiplication algorithm with an example.', 'Long Answer', 'Hard', 10),
('Digital Principles and Computer Organization', 'Describe the design and working of a 4-bit ALU.', 'Long Answer', 'Hard', 10),
('Digital Principles and Computer Organization', 'What is microprogramming? Explain with an example.', 'Long Answer', 'Hard', 8),
('Digital Principles and Computer Organization', 'Describe the different types of CPU scheduling algorithms.', 'Short Answer', 'Hard', 6),
('Digital Principles and Computer Organization', 'Explain the Von Neumann architecture and its significance in modern computing.', 'Long Answer', 'Hard', 10),

-- Foundations of Data Science (Easy)
('Foundations of Data Science', 'What is data science?', 'Short Answer', 'Easy', 3),
('Foundations of Data Science', 'Define a dataset.', 'Short Answer', 'Easy', 3),
('Foundations of Data Science', 'What is the difference between structured and unstructured data?', 'Short Answer', 'Easy', 4),
('Foundations of Data Science', 'What is a histogram used for in data science?', 'MCQ', 'Easy', 2),
('Foundations of Data Science', 'Explain the term "big data".', 'Short Answer', 'Easy', 4),

-- Foundations of Data Science (Medium)
('Foundations of Data Science', 'What are the key steps in a data science workflow?', 'Short Answer', 'Medium', 6),
('Foundations of Data Science', 'Explain the concept of data cleaning and why it is important.', 'Short Answer', 'Medium', 6),
('Foundations of Data Science', 'Describe the role of feature engineering in machine learning.', 'Long Answer', 'Medium', 8),
('Foundations of Data Science', 'What is exploratory data analysis (EDA), and why is it important?', 'Short Answer', 'Medium', 6),
('Foundations of Data Science', 'Compare and contrast supervised and unsupervised learning.', 'Long Answer', 'Medium', 8),

-- Foundations of Data Science (Hard)
('Foundations of Data Science', 'Explain the bias-variance tradeoff in machine learning.', 'Long Answer', 'Hard', 10),
('Foundations of Data Science', 'What are different types of distance metrics used in clustering algorithms?', 'Long Answer', 'Hard', 10),
('Foundations of Data Science', 'Describe how a neural network works and its applications in data science.', 'Long Answer', 'Hard', 8),
('Foundations of Data Science', 'Explain the role of Bayesian statistics in data science.', 'Short Answer', 'Hard', 6),
('Foundations of Data Science', 'Compare and contrast different types of regression techniques.', 'Long Answer', 'Hard', 10),

-- Object Oriented Programming (Easy)
('Object Oriented Programming', 'What is an object in OOP?', 'MCQ', 'Easy', 2),
('Object Oriented Programming', 'Define a class in OOP.', 'Short Answer', 'Easy', 3),
('Object Oriented Programming', 'What are the four pillars of OOP?', 'MCQ', 'Easy', 2),
('Object Oriented Programming', 'What is the difference between abstraction and encapsulation?', 'Short Answer', 'Easy', 4),
('Object Oriented Programming', 'Define polymorphism in OOP.', 'Short Answer', 'Easy', 4),

-- Object Oriented Programming (Medium)
('Object Oriented Programming', 'Explain the concept of constructors and destructors with examples.', 'Short Answer', 'Medium', 6),
('Object Oriented Programming', 'What is method overloading and method overriding? Explain with examples.', 'Short Answer', 'Medium', 6),
('Object Oriented Programming', 'Describe the differences between composition and inheritance.', 'Long Answer', 'Medium', 8),
('Object Oriented Programming', 'What is an interface in OOP? How is it different from an abstract class?', 'Short Answer', 'Medium', 6),
('Object Oriented Programming', 'Explain how access specifiers work in OOP with examples.', 'Long Answer', 'Medium', 8),

-- Object Oriented Programming (Hard)
('Object Oriented Programming', 'Describe the SOLID principles in OOP with examples.', 'Long Answer', 'Hard', 10),
('Object Oriented Programming', 'Explain multiple inheritance and its challenges. How can it be resolved?', 'Long Answer', 'Hard', 10),
('Object Oriented Programming', 'What is the diamond problem in OOP? How do programming languages handle it?', 'Long Answer', 'Hard', 8),
('Object Oriented Programming', 'Compare and contrast functional programming and object-oriented programming.', 'Short Answer', 'Hard', 6),
('Object Oriented Programming', 'Describe the role of design patterns in OOP. Give examples of commonly used design patterns.', 'Long Answer', 'Hard', 10),

-- Discrete Mathematics (Easy)
('Discrete Mathematics', 'What is a set in discrete mathematics?', 'MCQ', 'Easy', 2),
('Discrete Mathematics', 'Define a function in mathematics.', 'Short Answer', 'Easy', 3),
('Discrete Mathematics', 'What is a graph in discrete mathematics?', 'Short Answer', 'Easy', 4),
('Discrete Mathematics', 'What is a truth table used for?', 'MCQ', 'Easy', 2),
('Discrete Mathematics', 'Explain the difference between a finite and infinite set.', 'Short Answer', 'Easy', 4),

-- Discrete Mathematics (Medium)
('Discrete Mathematics', 'Explain the principle of mathematical induction with an example.', 'Short Answer', 'Medium', 6),
('Discrete Mathematics', 'What is a bijective function? Give an example.', 'Short Answer', 'Medium', 5),
('Discrete Mathematics', 'Describe the difference between Eulerian and Hamiltonian graphs.', 'Short Answer', 'Medium', 6),
('Discrete Mathematics', 'What are combinatorial permutations and combinations? Provide examples.', 'Long Answer', 'Medium', 8),
('Discrete Mathematics', 'Explain the concept of propositional logic and logical connectives.', 'Short Answer', 'Medium', 5),

-- Discrete Mathematics (Hard)
('Discrete Mathematics', 'Prove De Morgan’s Theorems using truth tables.', 'Long Answer', 'Hard', 10),
('Discrete Mathematics', 'Describe the Pigeonhole Principle with a real-world example.', 'Long Answer', 'Hard', 8),
('Discrete Mathematics', 'What is the chromatic number of a graph? Explain with an example.', 'Short Answer', 'Hard', 6),
('Discrete Mathematics', 'Explain the concept of recurrence relations and solve one using the substitution method.', 'Long Answer', 'Hard', 10),
('Discrete Mathematics', 'Discuss the applications of graph theory in computer science.', 'Long Answer', 'Hard', 10),

-- Introduction to Operating Systems (Easy)
('Introduction to Operating Systems', 'What is an operating system?', 'MCQ', 'Easy', 2),
('Introduction to Operating Systems', 'Define process scheduling.', 'Short Answer', 'Easy', 3),
('Introduction to Operating Systems', 'What is the purpose of virtual memory?', 'MCQ', 'Easy', 2),
('Introduction to Operating Systems', 'Differentiate between multitasking and multiprocessing.', 'Short Answer', 'Easy', 4),
('Introduction to Operating Systems', 'Explain the concept of deadlock.', 'Short Answer', 'Easy', 4),

-- Introduction to Operating Systems (Medium)
('Introduction to Operating Systems', 'Describe the working of a paging system.', 'Short Answer', 'Medium', 5),
('Introduction to Operating Systems', 'What are the different types of scheduling algorithms?', 'Short Answer', 'Medium', 6),
('Introduction to Operating Systems', 'Explain the concept of semaphores.', 'MCQ', 'Medium', 4),
('Introduction to Operating Systems', 'Describe the difference between kernel and user mode.', 'Short Answer', 'Medium', 5),
('Introduction to Operating Systems', 'What is the purpose of a file system?', 'Short Answer', 'Medium', 6),

-- Introduction to Operating Systems (Hard)
('Introduction to Operating Systems', 'Explain the process synchronization mechanisms with examples.', 'Long Answer', 'Hard', 10),
('Introduction to Operating Systems', 'Describe the different memory management techniques.', 'Long Answer', 'Hard', 8),
('Introduction to Operating Systems', 'How does a distributed operating system work?', 'Long Answer', 'Hard', 10),
('Introduction to Operating Systems', 'Explain in detail how system calls function.', 'Short Answer', 'Hard', 6),
('Introduction to Operating Systems', 'What is real-time scheduling, and how does it differ from traditional scheduling?', 'Long Answer', 'Hard', 10),

-- Theory of Computation (Easy)
('Theory of Computation', 'What is a finite automaton?', 'MCQ', 'Easy', 2),
('Theory of Computation', 'Define a regular expression.', 'Short Answer', 'Easy', 3),
('Theory of Computation', 'What is a context-free grammar?', 'MCQ', 'Easy', 2),
('Theory of Computation', 'Differentiate between deterministic and non-deterministic automata.', 'Short Answer', 'Easy', 4),
('Theory of Computation', 'Explain the concept of a Turing machine.', 'Short Answer', 'Easy', 4),

-- Theory of Computation (Medium)
('Theory of Computation', 'What is the pumping lemma for regular languages?', 'Short Answer', 'Medium', 5),
('Theory of Computation', 'Explain the Chomsky hierarchy.', 'Short Answer', 'Medium', 6),
('Theory of Computation', 'What is a pushdown automaton?', 'MCQ', 'Medium', 4),
('Theory of Computation', 'Describe the difference between P and NP problems.', 'Short Answer', 'Medium', 5),
('Theory of Computation', 'What is the halting problem?', 'Short Answer', 'Medium', 6),

-- Theory of Computation (Hard)
('Theory of Computation', 'Explain the concept of computability with examples.', 'Long Answer', 'Hard', 10),
('Theory of Computation', 'What is the significance of the Church-Turing thesis?', 'Long Answer', 'Hard', 8),
('Theory of Computation', 'Describe NP-completeness and give examples.', 'Long Answer', 'Hard', 10),
('Theory of Computation', 'Explain the role of undecidability in computational theory.', 'Short Answer', 'Hard', 6),
('Theory of Computation', 'Discuss the complexity classes and their relationships.', 'Long Answer', 'Hard', 10),

-- Artificial Intelligence and Machine Learning (Easy)
('Artificial Intelligence and Machine Learning', 'What is artificial intelligence?', 'MCQ', 'Easy', 2),
('Artificial Intelligence and Machine Learning', 'Define machine learning.', 'Short Answer', 'Easy', 3),
('Artificial Intelligence and Machine Learning', 'What are the types of machine learning?', 'MCQ', 'Easy', 2),
('Artificial Intelligence and Machine Learning', 'Explain supervised vs. unsupervised learning.', 'Short Answer', 'Easy', 4),
('Artificial Intelligence and Machine Learning', 'What is a neural network?', 'Short Answer', 'Easy', 4),

-- Artificial Intelligence and Machine Learning (Medium)
('Artificial Intelligence and Machine Learning', 'Explain the concept of decision trees.', 'Short Answer', 'Medium', 5),
('Artificial Intelligence and Machine Learning', 'What is reinforcement learning?', 'Short Answer', 'Medium', 6),
('Artificial Intelligence and Machine Learning', 'Describe the working of backpropagation.', 'MCQ', 'Medium', 4),
('Artificial Intelligence and Machine Learning', 'What is the role of feature engineering in ML?', 'Short Answer', 'Medium', 5),
('Artificial Intelligence and Machine Learning', 'Explain natural language processing.', 'Short Answer', 'Medium', 6),

-- Artificial Intelligence and Machine Learning (Hard)
('Artificial Intelligence and Machine Learning', 'Explain deep learning and its applications.', 'Long Answer', 'Hard', 10),
('Artificial Intelligence and Machine Learning', 'Discuss the bias-variance tradeoff.', 'Long Answer', 'Hard', 8),
('Artificial Intelligence and Machine Learning', 'Describe the working of convolutional neural networks.', 'Long Answer', 'Hard', 10),
('Artificial Intelligence and Machine Learning', 'Explain the concept of generative adversarial networks.', 'Short Answer', 'Hard', 6),
('Artificial Intelligence and Machine Learning', 'Discuss the ethical concerns in AI and ML.', 'Long Answer', 'Hard', 10),

-- Database Management Systems (Easy)
('Database Management Systems', 'What is a database?', 'MCQ', 'Easy', 2),
('Database Management Systems', 'Define a primary key.', 'Short Answer', 'Easy', 3),
('Database Management Systems', 'What is SQL?', 'MCQ', 'Easy', 2),
('Database Management Systems', 'Differentiate between relational and non-relational databases.', 'Short Answer', 'Easy', 4),
('Database Management Systems', 'Explain the concept of normalization.', 'Short Answer', 'Easy', 4),

-- Database Management Systems (Medium)
('Database Management Systems', 'Explain the different types of SQL joins with examples.', 'Short Answer', 'Medium', 6),
('Database Management Systems', 'What is ACID in database transactions? Explain with examples.', 'Short Answer', 'Medium', 6),
('Database Management Systems', 'Describe the different levels of database normalization.', 'Long Answer', 'Medium', 8),
('Database Management Systems', 'What is an index in a database? How does it improve performance?', 'Short Answer', 'Medium', 5),
('Database Management Systems', 'Explain the difference between OLTP and OLAP systems.', 'Short Answer', 'Medium', 6),

-- Database Management Systems (Hard)
('Database Management Systems', 'Describe the CAP theorem and its implications in distributed databases.', 'Long Answer', 'Hard', 10),
('Database Management Systems', 'What is a deadlock in databases? Explain deadlock prevention and detection techniques.', 'Long Answer', 'Hard', 10),
('Database Management Systems', 'Compare and contrast NoSQL and SQL databases. Discuss their use cases.', 'Long Answer', 'Hard', 8),
('Database Management Systems', 'Explain the concept of sharding in distributed databases.', 'Short Answer', 'Hard', 6),
('Database Management Systems', 'What are stored procedures and triggers? Provide examples.', 'Long Answer', 'Hard', 10),

-- Environmental Sciences and Sustainability (Easy)
('Environmental Sciences and Sustainability', 'What is sustainable development?', 'MCQ', 'Easy', 2),
('Environmental Sciences and Sustainability', 'Define climate change.', 'Short Answer', 'Easy', 3),
('Environmental Sciences and Sustainability', 'What are renewable energy sources?', 'MCQ', 'Easy', 2),
('Environmental Sciences and Sustainability', 'Explain the greenhouse effect.', 'Short Answer', 'Easy', 4),
('Environmental Sciences and Sustainability', 'What are the impacts of deforestation?', 'Short Answer', 'Easy', 4),

-- Environmental Sciences and Sustainability (Medium)
('Environmental Sciences and Sustainability', 'Discuss the major causes and effects of air pollution.', 'Short Answer', 'Medium', 6),
('Environmental Sciences and Sustainability', 'Explain the concept of carbon footprint and ways to reduce it.', 'Short Answer', 'Medium', 6),
('Environmental Sciences and Sustainability', 'Describe the various methods of solid waste management.', 'Long Answer', 'Medium', 8),
('Environmental Sciences and Sustainability', 'What are biodiversity hotspots? Give examples.', 'Short Answer', 'Medium', 5),
('Environmental Sciences and Sustainability', 'Explain the role of environmental impact assessment (EIA) in sustainable development.', 'Short Answer', 'Medium', 6),

-- Environmental Sciences and Sustainability (Hard)
('Environmental Sciences and Sustainability', 'Analyze the effects of climate change on global ecosystems.', 'Long Answer', 'Hard', 10),
('Environmental Sciences and Sustainability', 'What are the challenges in achieving global water sustainability?', 'Long Answer', 'Hard', 10),
('Environmental Sciences and Sustainability', 'Discuss the role of international agreements in combating environmental issues.', 'Long Answer', 'Hard', 8),
('Environmental Sciences and Sustainability', 'Explain the process of ecological succession with examples.', 'Short Answer', 'Hard', 6),
('Environmental Sciences and Sustainability', 'Evaluate the effectiveness of policies related to renewable energy adoption.', 'Long Answer', 'Hard', 10),

-- Cryptography and Cyber Security (Easy)
('Cryptography and Cyber Security', 'What is cryptography?', 'MCQ', 'Easy', 2),
('Cryptography and Cyber Security', 'Define symmetric encryption.', 'Short Answer', 'Easy', 3),
('Cryptography and Cyber Security', 'What is the purpose of hashing in security?', 'MCQ', 'Easy', 2),
('Cryptography and Cyber Security', 'Differentiate between encryption and decryption.', 'Short Answer', 'Easy', 4),
('Cryptography and Cyber Security', 'Explain the importance of cybersecurity.', 'Short Answer', 'Easy', 4),

-- Cryptography and Cyber Security (Medium)
('Cryptography and Cyber Security', 'Describe the working of RSA encryption.', 'Short Answer', 'Medium', 5),
('Cryptography and Cyber Security', 'What are different types of cryptographic attacks?', 'Short Answer', 'Medium', 6),
('Cryptography and Cyber Security', 'Explain the concept of public and private keys.', 'MCQ', 'Medium', 4),
('Cryptography and Cyber Security', 'What is the role of digital signatures in security?', 'Short Answer', 'Medium', 5),
('Cryptography and Cyber Security', 'Describe the working of SSL/TLS.', 'Short Answer', 'Medium', 6),

-- Cryptography and Cyber Security (Hard)
('Cryptography and Cyber Security', 'Explain the working of AES encryption in detail.', 'Long Answer', 'Hard', 10),
('Cryptography and Cyber Security', 'What is quantum cryptography, and how does it work?', 'Long Answer', 'Hard', 8),
('Cryptography and Cyber Security', 'Describe the challenges of blockchain security.', 'Long Answer', 'Hard', 10),
('Cryptography and Cyber Security', 'Explain the concept of zero-knowledge proofs.', 'Short Answer', 'Hard', 6),
('Cryptography and Cyber Security', 'Discuss the impact of cybersecurity threats on global security.', 'Long Answer', 'Hard', 10),

-- Big Data Analytics (Easy)
('Big Data Analytics', 'What is big data?', 'MCQ', 'Easy', 2),
('Big Data Analytics', 'Define structured and unstructured data.', 'Short Answer', 'Easy', 3),
('Big Data Analytics', 'What are the five V’s of big data?', 'MCQ', 'Easy', 2),
('Big Data Analytics', 'Explain the importance of data analytics.', 'Short Answer', 'Easy', 4),
('Big Data Analytics', 'What is data mining?', 'Short Answer', 'Easy', 4),

-- Big Data Analytics (Medium)
('Big Data Analytics', 'Describe the role of Hadoop in big data processing.', 'Short Answer', 'Medium', 5),
('Big Data Analytics', 'What is MapReduce, and how does it work?', 'Short Answer', 'Medium', 6),
('Big Data Analytics', 'Explain the concept of data warehousing.', 'MCQ', 'Medium', 4),
('Big Data Analytics', 'What are the advantages of using Apache Spark?', 'Short Answer', 'Medium', 5),
('Big Data Analytics', 'Describe the role of machine learning in big data analytics.', 'Short Answer', 'Medium', 6),

-- Big Data Analytics (Hard)
('Big Data Analytics', 'Explain the architecture of Hadoop Distributed File System.', 'Long Answer', 'Hard', 10),
('Big Data Analytics', 'What are the challenges in big data processing?', 'Long Answer', 'Hard', 8),
('Big Data Analytics', 'Describe the importance of predictive analytics in business.', 'Long Answer', 'Hard', 10),
('Big Data Analytics', 'Explain the concept of real-time big data analytics.', 'Short Answer', 'Hard', 6),
('Big Data Analytics', 'Discuss the impact of big data analytics on healthcare.', 'Long Answer', 'Hard', 10),

-- Web Technologies (Easy)
('Web Technologies', 'What is HTML?', 'MCQ', 'Easy', 2),
('Web Technologies', 'Define CSS and its role in web development.', 'Short Answer', 'Easy', 3),
('Web Technologies', 'What is JavaScript used for?', 'MCQ', 'Easy', 2),
('Web Technologies', 'Explain the importance of responsive design.', 'Short Answer', 'Easy', 4),
('Web Technologies', 'What are the different types of web development?', 'Short Answer', 'Easy', 4),

-- Web Technologies (Medium)
('Web Technologies', 'Describe the working of the Document Object Model (DOM).', 'Short Answer', 'Medium', 5),
('Web Technologies', 'What is AJAX, and how does it work?', 'Short Answer', 'Medium', 6),
('Web Technologies', 'Explain the role of RESTful APIs.', 'MCQ', 'Medium', 4),
('Web Technologies', 'What are the differences between client-side and server-side scripting?', 'Short Answer', 'Medium', 5),
('Web Technologies', 'Describe the working of the Fetch API.', 'Short Answer', 'Medium', 6),

-- Web Technologies (Hard)
('Web Technologies', 'Explain the working of a single-page application (SPA).', 'Long Answer', 'Hard', 10),
('Web Technologies', 'What are Progressive Web Apps (PWAs)?', 'Long Answer', 'Hard', 8),
('Web Technologies', 'Describe the importance of web security and HTTPS.', 'Long Answer', 'Hard', 10),
('Web Technologies', 'Explain the architecture of microservices in web applications.', 'Short Answer', 'Hard', 6),
('Web Technologies', 'Discuss the latest trends in web development.', 'Long Answer', 'Hard', 10),

-- Compiler Design (Easy)
('Compiler Design', 'What is a compiler?', 'MCQ', 'Easy', 2),
('Compiler Design', 'Define lexical analysis.', 'Short Answer', 'Easy', 3),
('Compiler Design', 'What is the role of a parser in compilation?', 'MCQ', 'Easy', 2),
('Compiler Design', 'Explain the purpose of an intermediate code generator.', 'Short Answer', 'Easy', 4),
('Compiler Design', 'What are the phases of a compiler?', 'Short Answer', 'Easy', 4),

-- Compiler Design (Medium)
('Compiler Design', 'Describe the working of a syntax analyzer.', 'Short Answer', 'Medium', 5),
('Compiler Design', 'What is semantic analysis?', 'Short Answer', 'Medium', 6),
('Compiler Design', 'Explain the concept of optimization in compilers.', 'MCQ', 'Medium', 4),
('Compiler Design', 'What is the role of symbol tables?', 'Short Answer', 'Medium', 5),
('Compiler Design', 'Describe code generation techniques.', 'Short Answer', 'Medium', 6),

-- Compiler Design (Hard)
('Compiler Design', 'Explain the architecture of a modern compiler.', 'Long Answer', 'Hard', 10),
('Compiler Design', 'What are context-free grammars?', 'Long Answer', 'Hard', 8),
('Compiler Design', 'Discuss the different types of parsing techniques.', 'Long Answer', 'Hard', 10),
('Compiler Design', 'Explain register allocation methods.', 'Short Answer', 'Hard', 6),
('Compiler Design', 'Discuss the impact of compiler design on performance.', 'Long Answer', 'Hard', 10),

-- Distributed Computing (Easy)
('Distributed Computing', 'What is distributed computing?', 'MCQ', 'Easy', 2),
('Distributed Computing', 'Define remote procedure call (RPC).', 'Short Answer', 'Easy', 3),
('Distributed Computing', 'What are the advantages of distributed systems?', 'MCQ', 'Easy', 2),
('Distributed Computing', 'Explain the concept of transparency in distributed systems.', 'Short Answer', 'Easy', 4),
('Distributed Computing', 'List the types of distributed architectures.', 'Short Answer', 'Easy', 4),

-- Distributed Computing (Medium)
('Distributed Computing', 'Describe the working of message passing in distributed systems.', 'Short Answer', 'Medium', 5),
('Distributed Computing', 'What is distributed consensus?', 'Short Answer', 'Medium', 6),
('Distributed Computing', 'Explain the CAP theorem.', 'MCQ', 'Medium', 4),
('Distributed Computing', 'What is the role of middleware in distributed computing?', 'Short Answer', 'Medium', 5),
('Distributed Computing', 'Describe different load balancing techniques in distributed computing.', 'Short Answer', 'Medium', 6),

-- Distributed Computing (Hard)
('Distributed Computing', 'Explain the architecture of a distributed file system.', 'Long Answer', 'Hard', 10),
('Distributed Computing', 'What are distributed hash tables (DHTs)?', 'Long Answer', 'Hard', 8),
('Distributed Computing', 'Discuss the different fault tolerance techniques in distributed computing.', 'Long Answer', 'Hard', 10),
('Distributed Computing', 'Explain the concept of distributed transactions.', 'Short Answer', 'Hard', 6),
('Distributed Computing', 'Discuss the impact of distributed computing on cloud computing.', 'Long Answer', 'Hard', 10),

-- Computer Networks (Easy)
('Computer Networks', 'What is a computer network?', 'MCQ', 'Easy', 2),
('Computer Networks', 'Define IP address.', 'Short Answer', 'Easy', 3),
('Computer Networks', 'What are the types of network topologies?', 'MCQ', 'Easy', 2),
('Computer Networks', 'Explain the function of a router.', 'Short Answer', 'Easy', 4),
('Computer Networks', 'List the OSI model layers.', 'Short Answer', 'Easy', 4),

-- Computer Networks (Medium)
('Computer Networks', 'Describe the working of the transport layer in the OSI model.', 'Short Answer', 'Medium', 5),
('Computer Networks', 'What is subnetting?', 'Short Answer', 'Medium', 6),
('Computer Networks', 'Explain the difference between TCP and UDP.', 'MCQ', 'Medium', 4),
('Computer Networks', 'What is the role of DNS in networking?', 'Short Answer', 'Medium', 5),
('Computer Networks', 'Describe different congestion control techniques in networking.', 'Short Answer', 'Medium', 6),

-- Computer Networks (Hard)
('Computer Networks', 'Explain the architecture of the Internet.', 'Long Answer', 'Hard', 10),
('Computer Networks', 'What are BGP and its role in networking?', 'Long Answer', 'Hard', 8),
('Computer Networks', 'Discuss different network security protocols.', 'Long Answer', 'Hard', 10),
('Computer Networks', 'Explain the concept of software-defined networking (SDN).', 'Short Answer', 'Hard', 6),
('Computer Networks', 'Discuss the impact of 5G technology on networking.', 'Long Answer', 'Hard', 10);


