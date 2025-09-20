import { Chart } from "@/components/ui/chart"
document.addEventListener("DOMContentLoaded", () => {
  // Check if user is logged in
  const isLoggedIn = localStorage.getItem("isLoggedIn")
  if (!isLoggedIn) {
    window.location.href = "login.html"
    return
  }

  // Initialize UI
  initializeUI()

  // Fetch dashboard data
  fetchDashboardStats()
  fetchRecentActivity()
  fetchRecentPapers()
  loadSubjectDistributionChart()

  // Set up event listeners
  setupEventListeners()

  // Start clock
  updateClock()
  setInterval(updateClock, 1000)
})

function initializeUI() {
  // Display user name
  const userName = document.getElementById("userName")
  const sidebarUserName = document.getElementById("sidebarUserName")
  const userRole = document.getElementById("userRole")

  if (userName) {
    userName.textContent = localStorage.getItem("userName") || "Teacher"
  }

  if (sidebarUserName) {
    sidebarUserName.textContent = localStorage.getItem("userName") || "Teacher"
  }

  if (userRole) {
    userRole.textContent = localStorage.getItem("userRole") || "Teacher"
  }

  // Set current date
  const currentDateElement = document.getElementById("currentDate")
  if (currentDateElement) {
    const options = { weekday: "long", year: "numeric", month: "long", day: "numeric" }
    const today = new Date()
    currentDateElement.textContent = today.toLocaleDateString("en-US", options)
  }
}

function updateClock() {
  const currentTimeElement = document.getElementById("currentTime")
  if (currentTimeElement) {
    const now = new Date()
    const hours = now.getHours().toString().padStart(2, "0")
    const minutes = now.getMinutes().toString().padStart(2, "0")
    const seconds = now.getSeconds().toString().padStart(2, "0")
    currentTimeElement.textContent = `${hours}:${minutes}:${seconds}`
  }
}

function setupEventListeners() {
  // Toggle sidebar
  const toggleSidebar = document.querySelector(".toggle-sidebar")
  if (toggleSidebar) {
    toggleSidebar.addEventListener("click", () => {
      const sidebar = document.querySelector(".sidebar")
      sidebar.classList.toggle("expanded")
    })
  }

  // Toggle theme
  const themeToggle = document.getElementById("themeToggle")
  if (themeToggle) {
    // Check if dark mode is enabled
    const isDarkMode = localStorage.getItem("darkMode") === "true"
    if (isDarkMode) {
      document.body.classList.add("dark")
      themeToggle.innerHTML = '<i class="fas fa-sun"></i>'
    }

    themeToggle.addEventListener("click", () => {
      document.body.classList.toggle("dark")
      const isDark = document.body.classList.contains("dark")
      localStorage.setItem("darkMode", isDark)

      if (isDark) {
        themeToggle.innerHTML = '<i class="fas fa-sun"></i>'
      } else {
        themeToggle.innerHTML = '<i class="fas fa-moon"></i>'
      }
    })
  }

  // Notification bell dropdown
  const notificationBell = document.querySelector(".notification-bell")
  if (notificationBell) {
    notificationBell.addEventListener("click", () => {
      // Toggle notification dropdown
      alert("Notifications feature coming soon!")
    })
  }
}

function fetchDashboardStats() {
  const userId = localStorage.getItem("userId")

  // Fetch dashboard statistics from the server
  fetch(`api/questions.php?action=getStats&userId=${userId}`)
    .then((response) => response.json())
    .then((data) => {
      if (data.success) {
        // Update statistics on the dashboard with animation
        animateCounter("totalQuestions", data.totalQuestions || 0)
        animateCounter("papersGenerated", data.papersGenerated || 0)
        animateCounter("totalSubjects", data.totalSubjects || 0)
        animateCounter("totalTemplates", data.totalTemplates || 0)
      } else {
        console.error("Error fetching stats:", data.message)
      }
    })
    .catch((error) => {
      console.error("Error:", error)
    })
}

function animateCounter(elementId, targetValue) {
  const element = document.getElementById(elementId)
  if (!element) return

  const duration = 2000 // 2 seconds
  const startTime = performance.now()
  const startValue = 0

  function updateCounter(currentTime) {
    const elapsedTime = currentTime - startTime
    const progress = Math.min(elapsedTime / duration, 1)

    // Use easeOutQuad easing function for smoother animation
    const easedProgress = 1 - (1 - progress) * (1 - progress)

    const currentValue = Math.floor(startValue + (targetValue - startValue) * easedProgress)
    element.textContent = currentValue

    if (progress < 1) {
      requestAnimationFrame(updateCounter)
    } else {
      element.textContent = targetValue
    }
  }

  requestAnimationFrame(updateCounter)
}

function fetchRecentActivity() {
  const userId = localStorage.getItem("userId")
  const activityList = document.getElementById("recentActivity")

  // Fetch recent activity from the server
  fetch(`api/questions.php?action=getRecentActivity&userId=${userId}`)
    .then((response) => response.json())
    .then((data) => {
      if (data.success && data.activities.length > 0) {
        // Clear the "no activity" message
        activityList.innerHTML = ""

        // Add each activity to the list with animation
        data.activities.forEach((activity, index) => {
          const activityItem = document.createElement("div")
          activityItem.className = "activity-item"
          activityItem.style.opacity = "0"
          activityItem.style.transform = "translateY(20px)"

          const activityDate = new Date(activity.timestamp)
          const formattedDate = activityDate.toLocaleString()

          let icon = ""
          switch (activity.type) {
            case "login":
              icon = '<i class="fas fa-sign-in-alt"></i>'
              break
            case "add_question":
              icon = '<i class="fas fa-plus-circle"></i>'
              break
            case "update_question":
              icon = '<i class="fas fa-edit"></i>'
              break
            case "delete_question":
              icon = '<i class="fas fa-trash-alt"></i>'
              break
            case "generate_paper":
              icon = '<i class="fas fa-file-alt"></i>'
              break
            default:
              icon = '<i class="fas fa-history"></i>'
          }

          activityItem.innerHTML = `
              <div class="activity-details">
                  <div class="activity-icon">${icon}</div>
                  <div class="activity-text">
                      <p>${activity.description}</p>
                      <small>${formattedDate}</small>
                  </div>
              </div>
          `

          activityList.appendChild(activityItem)

          // Animate the activity item
          setTimeout(() => {
            activityItem.style.transition = "opacity 0.5s ease, transform 0.5s ease"
            activityItem.style.opacity = "1"
            activityItem.style.transform = "translateY(0)"
          }, 100 * index)
        })
      }
    })
    .catch((error) => {
      console.error("Error:", error)
    })
}

function fetchRecentPapers() {
  const userId = localStorage.getItem("userId")
  const papersList = document.getElementById("recentPapers")

  // Fetch recent papers from the server
  fetch(`api/papers.php?action=getRecentPapers&userId=${userId}`)
    .then((response) => response.json())
    .then((data) => {
      if (data.success && data.papers.length > 0) {
        // Clear the "no papers" message
        papersList.innerHTML = ""

        // Add each paper to the list with animation
        data.papers.forEach((paper, index) => {
          const paperItem = document.createElement("div")
          paperItem.className = "paper-item"
          paperItem.style.opacity = "0"
          paperItem.style.transform = "translateY(20px)"

          const paperDate = new Date(paper.created_at)
          const formattedDate = paperDate.toLocaleString()

          paperItem.innerHTML = `
                        <div class="paper-details">
                            <h4>${paper.title}</h4>
                            <div class="paper-meta">
                                <span><i class="fas fa-book"></i> ${paper.subject}</span>
                                <span><i class="fas fa-star"></i> ${paper.total_marks} marks</span>
                                <span><i class="fas fa-clock"></i> ${paper.duration} min</span>
                            </div>
                            <small><i class="fas fa-calendar-alt"></i> ${formattedDate}</small>
                        </div>
                        <div class="paper-actions">
                            <button class="btn outline btn-sm" onclick="viewPaper(${paper.id})">
                                <i class="fas fa-eye"></i> View
                            </button>
                        </div>
                    `

          papersList.appendChild(paperItem)

          // Animate the paper item
          setTimeout(() => {
            paperItem.style.transition = "opacity 0.5s ease, transform 0.5s ease"
            paperItem.style.opacity = "1"
            paperItem.style.transform = "translateY(0)"
          }, 100 * index)
        })
      }
    })
    .catch((error) => {
      console.error("Error:", error)
    })
}

function loadSubjectDistributionChart() {
  const userId = localStorage.getItem("userId")

  // Fetch subject distribution data from the server
  fetch(`api/questions.php?action=getSubjectDistribution&userId=${userId}`)
    .then((response) => response.json())
    .then((data) => {
      if (data.success) {
        createSubjectDistributionChart(data.distribution)
      } else {
        console.error("Error fetching subject distribution:", data.message)
      }
    })
    .catch((error) => {
      console.error("Error:", error)
    })
}

function createSubjectDistributionChart(distribution) {
  const ctx = document.getElementById("subjectDistributionChart")
  if (!ctx) return

  // Extract subjects and counts
  const subjects = distribution.map((item) => item.subject)
  const counts = distribution.map((item) => item.count)

  // Generate colors
  const colors = generateChartColors(subjects.length)

  // Create the chart
  new Chart(ctx, {
    type: "doughnut",
    data: {
      labels: subjects,
      datasets: [
        {
          data: counts,
          backgroundColor: colors,
          borderWidth: 1,
        },
      ],
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: {
          position: "right",
          labels: {
            boxWidth: 15,
            padding: 15,
          },
        },
        tooltip: {
          callbacks: {
            label: (context) => {
              const label = context.label || ""
              const value = context.raw || 0
              const total = context.dataset.data.reduce((a, b) => a + b, 0)
              const percentage = Math.round((value / total) * 100)
              return `${label}: ${value} (${percentage}%)`
            },
          },
        },
      },
      animation: {
        animateRotate: true,
        animateScale: true,
      },
    },
  })
}

function generateChartColors(count) {
  const baseColors = [
    "#4361ee",
    "#3a0ca3",
    "#7209b7",
    "#f72585",
    "#4cc9f0",
    "#4895ef",
    "#560bad",
    "#b5179e",
    "#f15bb5",
    "#00b4d8",
  ]

  // If we have more subjects than base colors, generate additional colors
  if (count <= baseColors.length) {
    return baseColors.slice(0, count)
  }

  const colors = [...baseColors]

  for (let i = baseColors.length; i < count; i++) {
    const hue = Math.floor(Math.random() * 360)
    const saturation = 70 + Math.floor(Math.random() * 30)
    const lightness = 40 + Math.floor(Math.random() * 20)
    colors.push(`hsl(${hue}, ${saturation}%, ${lightness}%)`)
  }

  return colors
}

// Function to view a paper (placeholder)
function viewPaper(paperId) {
  window.location.href = `view-paper.html?id=${paperId}`
}

// Logout Button Handling
document.addEventListener("DOMContentLoaded", function () {
  const logoutBtn = document.getElementById("logoutBtn");

  if (logoutBtn) {
      logoutBtn.addEventListener("click", function (e) {
          e.preventDefault(); // Prevent default link behavior

          // Confirm logout
          const confirmLogout = confirm("Are you sure you want to log out?");
          if (!confirmLogout) return;

          // Clear user session data from localStorage
          localStorage.removeItem("isLoggedIn");
          localStorage.removeItem("userId");
          localStorage.removeItem("userName");
          localStorage.removeItem("userRole");

          // Redirect to the login page
          window.location.href = "../login.html"; // ✅ Adjusted the correct login page path
      });
  }
});


